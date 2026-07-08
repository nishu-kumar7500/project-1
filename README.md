# project-a-infra-inputs

Environment-specific Terraform input values for S3 service deployments.

## Structure

- dev/terraform.tfvars
- test/terraform.tfvars
- prod/terraform.tfvars

These tfvars files are consumed by the reusable Terraform repository workflow:

- ../../TF/.github/workflows/s3-deploy.yml

Expected path pattern in workflow:

- <tfvars_root>/<environment>/terraform.tfvars

## Notes

- Keep values environment-specific only.
- Do not store secrets in plaintext.
- Use unique S3 bucket names globally.
- For production, prefer SSE-KMS and stricter lifecycle/retention settings.
