# Linux User Provisioning

Bash script to automate Linux user onboarding from a CSV file.

## Features
- Creates department-wise groups automatically
- Adds Linux users with temporary password
- Forces password change on first login
- Skips users that already exist

## Usage
1. Add users in `users.csv` (format: name,dept,role)
2. Run the script:
```bash
./provision_users.sh
```

## Requirements
- Bash
- sudo/root access
