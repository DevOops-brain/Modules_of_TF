# variable "aws_region" {
#   default     = "us-west-2"
#   description = "AWS Region to deploy example API Gateway REST API"
#   type        = string
# }

# variable "rest_api_domain_name" {
#   default     = "example.com"
#   description = "Domain name of the API Gateway REST API for self-signed TLS certificate"
#   type        = string
# }

# variable "rest_api_name" {
#   default     = "api-gateway-rest-api-openapi-example-tf"
#   description = "Name of the API Gateway REST API (can be used to trigger redeployments)"
#   type        = string
# }

# variable "rest_api_path" {
#   default     = "/shohin_id"
#   description = "Path to create in the API Gateway REST API (can be used to trigger redeployments)"
#   type        = string
# }

# variable "environment" {
#     default = "terraform"
#     type = string
# }

variable "stage_name" {
  default = "dev"
  type = string
}

variable "endpoint_configuration" {
  default = "REGIONAL"
  type = string
}

variable "xray_tracing" {
  default = true
  type = bool
}

# variable "json_file_path" {
#   type = string
#   default = "api-gateway.json"
# }




# The below mentioned variables are present in the actual project.

#common variables in whole project

variable "project_name" {
  type    = string
  default = ""
# This variable is project specific, so it will be placed in the live file for this resource and not in the tfvars file.
}

variable "Environment" {
  type    = string
  default = ""
}

variable "maintainer" {
  type    = string
  default = ""
}

variable "service_name" {
  type = string
  default = ""
#   the value for this variable will be defined in live file.. not in tfvars
}

# variable "lambda_ses_email_arn"{
#   type = string
# }

# variable "lambda_sns_message_arn"{
#   type = string
# }

variable "json_file_path"{
  type = string
}

variable "vpc_endpoint_ids" {
  type = list
  default = null
}

variable "function_names" {
  type = list(string)
}

#This variable is created for tags.
variable "tag-project_name"{
   type = string
 }

variable "domain_name"{
  type = string
}