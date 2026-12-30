
# PostgreSQL Row Level Security (RLS) Penetration Audit & Lockdown

## Project Purpose
This project audits PostgreSQL Row Level Security (RLS) policies in a Supabase database to identify and test unauthorized cross-user data access.

## Features
- RLS policy verification
- Two-user authentication testing
- Profiles table security testing
- Applications table security testing
- Payments table security testing
- Automated PowerShell audit script
- Audit report generation

## Technologies Used
- PostgreSQL
- Supabase
- PowerShell
- REST API
- Visual Studio Code

## Project Files
- security_test.ps1
- security_test.sh
- audit_report.txt

## How to Run
1. Configure Supabase project URL and publishable API key.
2. Authenticate User A and User B.
3. Set required environment variables.
4. Run the PowerShell script:

```powershell
.\security_test.ps1
```

## Security Notes
- Never upload API secrets or access tokens.
- Test only databases you own or are authorized to audit.
- SQL Editor results alone do not prove RLS enforcement; API tests use authenticated user tokens.

## Future Improvements
- Automated cross-user testing
- Detailed vulnerability reporting
- Better error handling
- Additional RLS policy checks
