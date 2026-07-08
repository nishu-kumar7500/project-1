aws_region          = "us-east-1"
environment         = "prod"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "confidential"
hcp_organization    = "your-hcp-org"
hcp_workspace_name  = "project-a-prod-network"
additional_tags = {
  Application = "project-a"
}

vpc_name       = "project-a-prod-vpc"
vpc_cidr_block = "10.30.0.0/16"

public_subnets = {
  az1 = { name = "prod-public-1", cidr_block = "10.30.1.0/24", availability_zone = "us-east-1a" }
  az2 = { name = "prod-public-2", cidr_block = "10.30.2.0/24", availability_zone = "us-east-1b" }
}

private_subnets = {
  az1 = { name = "prod-private-1", cidr_block = "10.30.11.0/24", availability_zone = "us-east-1a" }
  az2 = { name = "prod-private-2", cidr_block = "10.30.12.0/24", availability_zone = "us-east-1b" }
}

tags = {
  Workload   = "critical"
  Compliance = "internal"
}
