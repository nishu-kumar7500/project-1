aws_region          = "us-east-1"
environment         = "staging"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"
hcp_organization    = "your-hcp-org"
hcp_workspace_name  = "project-a-staging-network"
additional_tags = {
  Application = "project-a"
}

vpc_name       = "project-a-staging-vpc"
vpc_cidr_block = "10.28.0.0/16"

public_subnets = {
  az1 = { name = "staging-public-1", cidr_block = "10.28.1.0/24", availability_zone = "us-east-1a" }
}

private_subnets = {
  az1 = { name = "staging-private-1", cidr_block = "10.28.11.0/24", availability_zone = "us-east-1a" }
}

tags = {
  Workload = "shared"
}
