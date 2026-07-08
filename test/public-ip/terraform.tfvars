aws_region          = "us-east-1"
environment         = "test"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"

additional_tags = {
  Application = "project-a"
}

name        = "project-a-test-eip"
instance_id = null

tags = {
  Workload = "pre-production"
  Service  = "public-ip"
}