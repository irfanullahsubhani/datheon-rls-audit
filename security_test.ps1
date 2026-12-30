# PostgreSQL RLS Security Audit - Supabase REST API
$ErrorActionPreference = "Stop"

Write-Host "`n=== SUPABASE RLS SECURITY AUDIT ===" -ForegroundColor Cyan

$SUPABASE_URL = $env:SUPABASE_URL
$KEY = $env:SUPABASE_KEY
$TOKEN_A = $env:USER_A_TOKEN
$TOKEN_B = $env:USER_B_TOKEN

if ([string]::IsNullOrWhiteSpace($SUPABASE_URL) -or
    [string]::IsNullOrWhiteSpace($KEY) -or
    [string]::IsNullOrWhiteSpace($TOKEN_A) -or
    [string]::IsNullOrWhiteSpace($TOKEN_B)) {
    Write-Host "ERROR: Set SUPABASE_URL, SUPABASE_KEY, USER_A_TOKEN and USER_B_TOKEN first." -ForegroundColor Red
    exit 1
}

$headersA = @{ apikey = $KEY; Authorization = "Bearer $TOKEN_A" }
$headersB = @{ apikey = $KEY; Authorization = "Bearer $TOKEN_B" }

try {
    $profileB = @(Invoke-RestMethod -Uri "$SUPABASE_URL/rest/v1/profiles?select=id" -Headers $headersB -Method Get)
    if ($profileB.Count -lt 1) { throw "User B profile not found or not readable." }
    $userBId = [string]$profileB[0].id

    $tests = @(
        @{ Table = "profiles"; Filter = "id=eq.$userBId" },
        @{ Table = "applications"; Filter = "user_id=eq.$userBId" },
        @{ Table = "payments"; Filter = "user_id=eq.$userBId" }
    )

    $failed = 0
    foreach ($test in $tests) {
        $uri = "$SUPABASE_URL/rest/v1/$($test.Table)?$($test.Filter)&select=*"
        try {
            $rows = @(Invoke-RestMethod -Uri $uri -Method Get -Headers $headersA)
            if ($rows.Count -eq 0) {
                Write-Host "PASS: $($test.Table) - no User B rows exposed to User A" -ForegroundColor Green
            } else {
                Write-Host "FAIL: $($test.Table) - $($rows.Count) User B row(s) exposed to User A" -ForegroundColor Red
                $failed++
            }
        } catch {
            Write-Host "ERROR: $($test.Table) - $($_.Exception.Message)" -ForegroundColor Red
            $failed++
        }
    }

    Write-Host "`n=== AUDIT SUMMARY ===" -ForegroundColor Cyan
    if ($failed -eq 0) {
        Write-Host "RESULT: ALL CROSS-USER SELECT TESTS PASSED" -ForegroundColor Green
    } else {
        Write-Host "RESULT: $failed TEST(S) FAILED OR COULD NOT BE VERIFIED" -ForegroundColor Red
        exit 2
    }
}
catch {
    Write-Host "AUDIT ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
finally {
    Write-Host "`n=== AUDIT FINISHED ===" -ForegroundColor Cyan
}
