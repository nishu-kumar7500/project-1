aws_region          = "us-east-1"
environment         = "prod"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "confidential"

additional_tags = {
  Application = "project-a"
}

name                        = "project-a-prod-app-01"
ami_id                      = "ami-REPLACE_ME_PROD"
instance_type               = "t3.small"
subnet_id                   = "subnet-REPLACE_ME_PROD"
security_group_ids          = ["sg-REPLACE_ME_PROD"]
key_name                    = null
associate_public_ip_address = false
iam_instance_profile        = null
user_data                   = null

root_block_device = {
  volume_type           = "gp3"
  volume_size           = 40
  encrypted             = true
  delete_on_termination = true
  kms_key_id            = null
}

tags = {
  Workload = "critical"
  Service  = "ec2"
}