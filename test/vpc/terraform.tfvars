aws_region          = "us-east-1"
environment         = "test"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"

additional_tags = {
  Application = "project-a"
}

name                    = "project-a-test-vpc"
cidr_block              = "10.20.0.0/16"
enable_dns_support      = true
enable_dns_hostnames    = true
create_internet_gateway = true

tags = {
  Workload = "pre-production"
  Service  = "vpc"
}