terraform {
  required_version = ">= 1.6.0, < 2.0.0"
}

module "network" {
  source = "git::https://github.com/your-org/terraform-platform.git//services/network?ref=v1.0.0"

  aws_region          = var.aws_region
  environment         = var.environment
  project_name        = var.project_name
  owner               = var.owner
  cost_center         = var.cost_center
  data_classification = var.data_classification
  service_name        = "network"
  hcp_organization    = var.hcp_organization
  hcp_workspace_name  = var.hcp_workspace_name
  additional_tags     = var.additional_tags

  vpc_name        = var.vpc_name
  vpc_cidr_block  = var.vpc_cidr_block
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  tags            = var.tags
}

output "vpc_id" {
  description = "VPC ID created by platform network service"
  value       = module.network.vpc_id
}

variable "aws_region" {
  type        = string
  description = "AWS region for this environment"
}

variable "environment" {
  type        = string
  description = "Environment name"

  validation {
    condition     = contains(["dev", "qa", "uat", "staging", "prod"], lower(var.environment))
    error_message = "environment must be one of dev, qa, uat, staging, prod"
  }
}

variable "project_name" {
  type        = string
  description = "Project name"
}

variable "owner" {
  type        = string
  description = "Owner team"
}

variable "cost_center" {
  type        = string
  description = "Cost center"
}

variable "data_classification" {
  type        = string
  description = "Data classification"
  default     = "internal"
}

variable "hcp_organization" {
  type        = string
  description = "HCP Terraform organization"
}

variable "hcp_workspace_name" {
  type        = string
  description = "HCP Terraform workspace name"
}

variable "additional_tags" {
  type        = map(string)
  description = "Additional default tags"
  default     = {}
}

variable "vpc_name" {
  type        = string
  description = "VPC name"
}

variable "vpc_cidr_block" {
  type        = string
  description = "VPC CIDR"

  validation {
    condition     = can(cidrhost(var.vpc_cidr_block, 0))
    error_message = "vpc_cidr_block must be valid CIDR"
  }
}

variable "public_subnets" {
  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
  description = "Public subnets"
}

variable "private_subnets" {
  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
  description = "Private subnets"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}
