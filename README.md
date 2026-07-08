# project-a-infra-inputs

Environment-specific Terraform input values for all supported service deployments.

## Structure

- dev/<service>/terraform.tfvars
- test/<service>/terraform.tfvars
- prod/<service>/terraform.tfvars

Supported services:

- s3
- vpc
- subnet
- security-group
- ec2
- alb
- public-ip

These tfvars files are consumed by the reusable Terraform repository workflow:

- ../../TF/.github/workflows/s3-deploy.yml

Expected path pattern in workflow:

- <tfvars_root>/<environment>/<service>/terraform.tfvars

## Notes

- Keep values environment-specific only.
- Replace placeholder IDs such as VPC, subnet, security group, instance, and AMI IDs before deployment.
- Do not store secrets in plaintext.
- Use unique S3 bucket names globally.
- For production, prefer SSE-KMS and stricter lifecycle and retention settings.
