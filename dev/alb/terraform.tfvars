aws_region          = "us-east-1"
environment         = "dev"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"

additional_tags = {
  Application = "project-a"
}

name                       = "project-a-dev-alb"
internal                   = false
security_group_ids         = ["sg-REPLACE_ME_DEV"]
subnet_ids                 = ["subnet-REPLACE_ME_DEV_A", "subnet-REPLACE_ME_DEV_B"]
enable_deletion_protection = false
idle_timeout               = 60
vpc_id                     = "vpc-REPLACE_ME_DEV"
target_group_name          = "project-a-dev-tg"
target_group_port          = 80
target_group_protocol      = "HTTP"
target_type                = "instance"
listener_port              = 80
listener_protocol          = "HTTP"

health_check = {
  enabled             = true
  interval            = 30
  path                = "/"
  healthy_threshold   = 3
  unhealthy_threshold = 3
  timeout             = 5
  matcher             = "200"
  protocol            = "HTTP"
}

target_instance_ids = []

tags = {
  Workload = "non-critical"
  Service  = "alb"
}