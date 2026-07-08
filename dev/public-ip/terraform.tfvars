aws_region          = "us-east-1"
environment         = "dev"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"

additional_tags = {
  Application = "project-a"
}

name        = "project-a-dev-eip"
instance_id = null

tags = {
  Workload = "non-critical"
  Service  = "public-ip"
}