## Credential of CloudFlare
Token value
2EoLcbvQnwPcvGKcylequuqnFfWpvHkWTGSeFE5v

Use the following credentials for S3 clients:
Access Key ID
93467d05337a54295307ffe2023beafc

Secret Access Key
776fe1889a3c315a6c0c8038364972f0222b27071575c37308c18c78c6a13d92

Account ID
d3098de57318dc43bf12aa15611613e9


## Project Structure
- `backup.sh` → Script that performs backup and upload
- `crontab-example.txt` → Shows how to schedule cron job
- `README.md` → Documentation

## Requirements
- Linux server or WSL
- MongoDB installed
- AWS CLI v2 installed
- Cloudflare R2 credentials configured (`aws configure`)

## Usage
1. Make the script executable:
   ```bash
   chmod +x backup.sh