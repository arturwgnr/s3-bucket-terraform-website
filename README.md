# S3 Static Website — Terraform

Static website hosted on AWS S3, provisioned entirely via Terraform. No manual console clicks.

## Stack
- Terraform (HCL)
- AWS S3
- IAM Bucket Policy

## What this provisions
- S3 bucket with static website hosting enabled
- Block Public Access disabled via code
- Bucket policy granting public `s3:GetObject`
- `index.html` uploaded as S3 object

## Deploy
```bash
terraform init
terraform plan
terraform apply
```

## Key concept
Infrastructure that doesn't exist as code doesn't really exist. This bucket, its permissions, and its content are fully defined in `main.tf` — reproducible in any AWS account with one command.

## Author
Artur Wagner · Cloud Engineer
