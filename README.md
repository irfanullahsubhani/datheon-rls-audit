# PostgreSQL Row Level Security (RLS) Penetration Audit & Lockdown

## Project overview
This project demonstrates how PostgreSQL Row Level Security (RLS) can protect user-owned records in a Supabase database. It includes SQL policy examples, a PowerShell cross-user SELECT test, and an audit report.

## Database tables
- `profiles` — owner column: `id`
- `applications` — owner column: `user_id`
- `payments` — owner column: `user_id`

## RLS policies
The SQL file `sql/rls_policies.sql` contains example policies. Review table and column names before running it in your own Supabase project.

## Run the PowerShell test
Requirements: Windows PowerShell 5.1+ and a Supabase project you own or are authorized to test.

1. Copy `.env.example` to `.env` or set the environment variables in your PowerShell session.
2. Set these variables (do not commit real values):
   - `SUPABASE_URL`
   - `SUPABASE_KEY` (publishable/anon key)
   - `USER_A_TOKEN` (authenticated access token for User A)
   - `USER_B_TOKEN` (authenticated access token for User B)
3. Run:

```powershell
$env:SUPABASE_URL = "https://YOUR_PROJECT.supabase.co"
$env:SUPABASE_KEY = "YOUR_PUBLISHABLE_KEY"
$env:USER_A_TOKEN = "USER_A_ACCESS_TOKEN"
$env:USER_B_TOKEN = "USER_B_ACCESS_TOKEN"
.\security_test.ps1
```

The script uses User B's authenticated session to identify User B's profile, then checks whether User A can read User B's rows in the three tables.

## Security notes
- Never commit passwords, access tokens, service-role keys, or other secrets.
- Use only a database you own or are authorized to audit.
- Supabase SQL Editor queries run with elevated database privileges and are not a substitute for authenticated API tests.
- This script tests cross-user **SELECT isolation only**. It is not a complete penetration test and does not test every INSERT, UPDATE, DELETE, RPC, storage, or administrative path.

## Files
- `security_test.ps1` — automated cross-user SELECT test
- `sql/rls_policies.sql` — example RLS policies
- `audit_report.txt` — summary of the tests performed
- `.env.example` — environment-variable template
- `.gitignore` — excludes local secrets
