aws_region          = "us-east-1"
environment         = "dev"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"

additional_tags = {
  Application = "project-a"
}

vpc_id = "vpc-REPLACE_ME_DEV"

subnets = [
  {
    name                    = "project-a-dev-public-a"
    cidr_block              = "10.10.1.0/24"
    availability_zone       = "us-east-1a"
    map_public_ip_on_launch = true
    tags = {
      Tier = "public"
    }
  },
  {
    name                    = "project-a-dev-private-a"
    cidr_block              = "10.10.11.0/24"
    availability_zone       = "us-east-1a"
    map_public_ip_on_launch = false
    tags = {
      Tier = "private"
    }
  }
]

tags = {
  Workload = "non-critical"
  Service  = "subnet"
}