aws_region          = "us-east-1"
environment         = "dev"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"
hcp_organization    = "your-hcp-org"
hcp_workspace_name  = "project-a-dev-network"
additional_tags = {
  Application = "project-a"
}

vpc_name       = "project-a-dev-vpc"
vpc_cidr_block = "10.10.0.0/16"

public_subnets = {
  az1 = { name = "dev-public-1", cidr_block = "10.10.1.0/24", availability_zone = "us-east-1a" }
}

private_subnets = {
  az1 = { name = "dev-private-1", cidr_block = "10.10.11.0/24", availability_zone = "us-east-1a" }
}

tags = {
  Workload = "shared"
}
