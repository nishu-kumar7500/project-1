aws_region          = "us-east-1"
environment         = "prod"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "confidential"

additional_tags = {
  Application = "project-a"
}

name        = "project-a-prod-eip"
instance_id = null

tags = {
  Workload = "critical"
  Service  = "public-ip"
}