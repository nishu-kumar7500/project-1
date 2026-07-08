aws_region          = "us-east-1"
environment         = "prod"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "confidential"

additional_tags = {
  Application = "project-a"
}

bucket_name             = "project-a-prod-s3-001-unique"
force_destroy           = false
versioning_enabled      = true
block_public_access     = true
object_ownership        = "BucketOwnerEnforced"
kms_key_arn             = "arn:aws:kms:us-east-1:123456789012:key/REPLACE_ME"
allow_tls_requests_only = true
bucket_policy_json      = null

enable_access_logging  = true
access_log_bucket_name = "project-a-prod-access-logs-001-unique"
access_log_prefix      = "s3-access-logs/project-a/prod/"

lifecycle_rules = []
cors_rules      = []

object_lock_enabled = false
object_lock_mode    = null
object_lock_days    = null
object_lock_years   = null

tags = {
  Workload   = "critical"
  Compliance = "confidential"
  Service    = "s3"
}