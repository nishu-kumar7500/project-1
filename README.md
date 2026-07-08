# project-a-infra Starter Repository

This folder is a ready starter for a separate project-specific infrastructure repository.

## Environments

- dev
- qa
- uat
- staging
- prod

Each environment contains:

- main.tf
- backend.tf
- terraform.tfvars

## How to use

1. Create a new repository named project-a-infra.
2. Copy this folder contents into that repository root.
3. Update module source URL and version in each environment main.tf.
4. Set HCP organization and workspace values per environment.
5. Run init with backend config:
   terraform init -backend-config="organization=<org>" -backend-config="workspaces.name=<workspace>"
6. Run terraform plan and apply through CI workflows.
