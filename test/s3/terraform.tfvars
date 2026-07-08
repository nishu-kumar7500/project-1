aws_region          = "us-east-1"
environment         = "test"
project_name        = "project-a"
owner               = "platform-team"
cost_center         = "cc-1001"
data_classification = "internal"

additional_tags = {
  Application = "project-a"
}

bucket_name             = "project-a-test-s3-001-unique"
force_destroy           = false
versioning_enabled      = true
block_public_access     = true
object_ownership        = "BucketOwnerEnforced"
kms_key_arn             = null
allow_tls_requests_only = true
bucket_policy_json      = null

enable_access_logging  = false
access_log_bucket_name = null
access_log_prefix      = "s3-access-logs/project-a/test/"

lifecycle_rules = []
cors_rules      = []

object_lock_enabled = false
object_lock_mode    = null
object_lock_days    = null
object_lock_years   = null

tags = {
  Workload   = "pre-production"
  Compliance = "internal"
  Service    = "s3"
}