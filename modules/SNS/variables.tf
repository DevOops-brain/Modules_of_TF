variable "topic_name" {
  description = "The name of the SNS topic."
  type = string
  default = "Vb-example-sns"
}

variable "subscription_protocol" {
  description = "The protocol for the subscription (e.g., 'email', 'sms', 'lambda')."
  type = string
  default = "email"
}

variable "subscription_endpoints" {
  description = "List of subscription endpoints (e.g., email addresses, phone numbers, ARNs)."
  type        = list(string)
  default = ["aws-team@vebuin.com"]
}