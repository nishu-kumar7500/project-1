aws_region          = "us-east-1"
environment         = "prod"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "confidential"

additional_tags = {
  Application = "project-a"
}

name        = "project-a-prod-web-sg"
description = "Security group for production web workloads"
vpc_id      = "vpc-REPLACE_ME_PROD"

ingress_rules = [
  {
    ip_protocol = "tcp"
    from_port   = 80
    to_port     = 80
    cidr_ipv4   = "0.0.0.0/0"
    description = "Allow HTTP"
  },
  {
    ip_protocol = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_ipv4   = "0.0.0.0/0"
    description = "Allow HTTPS"
  }
]

egress_rules = [
  {
    ip_protocol = "-1"
    cidr_ipv4   = "0.0.0.0/0"
    description = "Allow all outbound IPv4 traffic"
  }
]

tags = {
  Workload = "critical"
  Service  = "security-group"
}