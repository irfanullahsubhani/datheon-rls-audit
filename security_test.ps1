
# PostgreSQL RLS Security Audit
# Supabase REST API - Windows PowerShell

Write-Host "`n=== SUPABASE RLS SECURITY AUDIT ===" -ForegroundColor Cyan

# Configuration
$SUPABASE_URL = $env:SUPABASE_URL
$KEY = $env:SUPABASE_KEY
$TOKEN_A = $env:USER_A_TOKEN
$TOKEN_B = $env:USER_B_TOKEN

# Validate configuration
if (!$SUPABASE_URL -or !$KEY -or !$TOKEN_A -or !$TOKEN_B) {
    Write-Host "ERROR: Required environment variables are missing." -ForegroundColor Red
    exit 1
}

$HEADERS_A = @{
    apikey = $KEY
    Authorization = "Bearer $TOKEN_A"
}

$HEADERS_B = @{
    apikey = $KEY
    Authorization = "Bearer $TOKEN_B"
}

# Test cross-user access
$TABLES = @("profiles", "applications", "payments")

foreach ($TABLE in $TABLES) {
    Write-Host "`nTesting table: $TABLE" -ForegroundColor Yellow

    try {
        $RESULT = Invoke-RestMethod `
            -Uri "$SUPABASE_URL/rest/v1/$($TABLE)?select=*" `
            -Method GET `
            -Headers $HEADERS_A

        if ($RESULT.Count -eq 0) {
            Write-Host "PASS: No unauthorized rows visible to User A" -ForegroundColor Green
        }
        else {
            Write-Host "REVIEW: User A can see $($RESULT.Count) row(s)." -ForegroundColor Yellow
        }
    }
    catch {
        Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "`n=== AUDIT FINISHED ===" -ForegroundColor Cyan
