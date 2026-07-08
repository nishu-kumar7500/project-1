aws_region          = "us-east-1"
environment         = "prod"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "confidential"

additional_tags = {
  Application = "project-a"
}

vpc_id = "vpc-REPLACE_ME_PROD"

subnets = [
  {
    name                    = "project-a-prod-public-a"
    cidr_block              = "10.30.1.0/24"
    availability_zone       = "us-east-1a"
    map_public_ip_on_launch = true
    tags = {
      Tier = "public"
    }
  },
  {
    name                    = "project-a-prod-private-a"
    cidr_block              = "10.30.11.0/24"
    availability_zone       = "us-east-1a"
    map_public_ip_on_launch = false
    tags = {
      Tier = "private"
    }
  }
]

tags = {
  Workload = "critical"
  Service  = "subnet"
}