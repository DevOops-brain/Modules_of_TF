#-------------------- Meta variables ---------------------#
variable "project_name" {
  type    = string
  default = ""
}

variable "Environment" {
  type    = string
  default = ""
}

variable "name" {
  type    = string
  default = ""
}

variable "maintainer" {
  type    = string
  default = ""
}

#-------------------- Lambda config variables ---------------------#
variable "handler" {
  type        = string
  description = "Name of the lambda function handler"
  default       = "index.test"
}

variable "runtime" {
  type    = string
  default = "python3.8"
}

variable "memory_size" {
  type        = string
  description = "Memory Lambda in MB"
  default     = "256"
}

variable "timeout" {
  type        = string
  description = "Timeout Lambda in Seconds"
  default     = "900"
}

variable "cors" {
  description = "CORS settings for the lambda function URL"
  default     = [{}]
  type        = any
}

# variable "vpc_security_group_ids" {
#   description = "List of security group ids when Lambda Function should run in the VPC."
#   type        = list(string)
#   default     = null
# }

variable "s3_bucket" {
  type    = string
  default = null
}

variable "authorization_type" {
  type    = string
  default = null
}

variable "s3_bucket_key" {
  type    = string
  default = null
}

variable "s3_bucket_layer_key" {
  type    = string
  default = null
}

variable "trusted_entities" {
  description = "List of additional trusted entities for assuming Lambda Function role (trust relationship)"
  type        = any
  default     = []
}

variable "lambda_at_edge" {
  description = "Set this to true if using Lambda@Edge, to enable publishing, limit the timeout, and allow edgelambda.amazonaws.com to invoke the function"
  type        = bool
  default     = false
}

variable "lambda_at_edge_logs_all_regions" {
  description = "Whether to specify a wildcard in IAM policy used by Lambda@Edge to allow logging in all regions"
  type        = bool
  default     = true
}

variable "package_type" {
  type = string
}

variable "compatible_architectures" {
  type = list(string)
}

variable "image_uri" {
  type    = string
  default = null
}

variable "lambda_layer" {
  type        = bool
  description = "is lambda layer required"
  default     = false
}

variable "logging_enable" {
  type        = bool
  description = "is advanced logging required"
  default     = false
}

variable "environment_variables" {
  description = "A map that defines environment variables for the Lambda Function."
  type        = map(string)
  default     = {}
}

variable "description" {
  type    = string
  default = ""
}

variable "logging_log_group" {
  type    = string
  default = ""
}

variable "logging_log_format" {
  type    = string
  default = ""
}

variable "logging_application_log_level" {
  type    = string
  default = ""
}

variable "logging_system_log_level" {
  type    = string
  default = ""
}

variable "tags" {
  description = "A map that defines Tags to be Attached to resources."
  type        = map(string)
  default     = {}
}

#-------------------- Networking configs ---------------------#
variable "vpc_subnet_ids" {
  description = "List of subnet ids when Lambda Function should run in the VPC. Usually private or intra subnets."
  type        = list(string)
  default     = null
}

variable "vpc_id" {
  type = string
  default = ""
}

variable "ingress" {
  description = "Ingress rules for the ECS security group."
  default     = [{}]
  type        = any
}

variable "egress" {
  description = "Egress rules for the ECS security group."
  default     = [{}]
  type        = any
}

variable "sg_name" {
  type    = string
  default = ""
}

#-------------------- Lambda Role ---------------------#
variable "create_role" {
  type    = bool
  default = false
}

variable "lambda_role" {
  type    = string
  default = ""
}

variable "policy_arn" {
  type = list(any)
}