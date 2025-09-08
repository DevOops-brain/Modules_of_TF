#--------common variables----------

variable "project_name" {
  type    = string
  default = "project"
}

variable "environment" {
  type    = string
  default = "test"
}

variable "vendor" {
  type    = string
  default = "vb"
}

variable "identifier" {
  type = string
}



# variable "name" {
#   type        = string
#   description = "The name of the SNS topic."
#   default     = "Vb-example-sns"
# }

variable "display_name" {
  type        = string
  description = "The display name for the topic."
  default     = "Vb-example-sns"
}

variable "protocol" {
  type        = string
  description = "The protocol for the subscription (e.g., 'email', 'sms', 'lambda')."
  default     = "email"
}

variable "subscription_endpoints" {
  type        = list(string)
  description = "List of subscription endpoints (e.g., email addresses, phone numbers, ARNs)."
  default     = ["aws-team@vebuin.com"]
}


variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to the SNS."
  default = {
    Purpose = "SNS queue testing"
  }
}