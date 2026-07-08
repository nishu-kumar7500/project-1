aws_region          = "us-east-1"
environment         = "test"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"

additional_tags = {
  Application = "project-a"
}

name                        = "project-a-test-app-01"
ami_id                      = "ami-REPLACE_ME_TEST"
instance_type               = "t3.micro"
subnet_id                   = "subnet-REPLACE_ME_TEST"
security_group_ids          = ["sg-REPLACE_ME_TEST"]
key_name                    = null
associate_public_ip_address = true
iam_instance_profile        = null
user_data                   = null

root_block_device = {
  volume_type           = "gp3"
  volume_size           = 20
  encrypted             = true
  delete_on_termination = true
  kms_key_id            = null
}

tags = {
  Workload = "pre-production"
  Service  = "ec2"
}