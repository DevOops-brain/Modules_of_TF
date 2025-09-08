########--------------- SNS Modlue ---------------#########
#
#  For all the required SNS parameters and their use please follow the official documentation.
#  Creating a topic: https://docs.aws.amazon.com/sns/latest/dg/sns-create-topic.html
#  Subscribing to a topic: https://docs.aws.amazon.com/sns/latest/dg/sns-create-subscribe-endpoint-to-topic.html
#
# ---------- Points to note ----------
# 1. Update `source` path to the actual path of your module.
# 2. The variables 'vendor', 'project_name' and 'environment' must be set in `.tfvars` if used with distributed environment structure.
# 3. All the required and optional variables will go in locals `sns_configs` as an object.
# 4. `display_name` will show up in the Email title. choose meaning full names as per every use case.
# 5. `subscription_endpoints` is Endpoint to send data to. The contents vary with the protocol. It accepts list.
# 6. `protocol` is for subscription. for all the valid values please refer Official AWS Docs.
#

locals {
  sns_configs = [
    {
      identifier = "one"
      display_name = "Hello! Notification from ${var.project_name}"
      subscription_endpoints = ["aws-team@vebuin.com"]
      protocol = "email"
      tags = {
        Purpose = "Test SNS using terraform"
      }
    },
    {
      identifier = "two"
      display_name = "Hello! Notification from ${var.project_name}"
      subscription_endpoints = ["aws-team@vebuin.com"]
      protocol = "email"
      tags = {
        Purpose = "Test SNS using terraform"
      }
    }
  ]

  sns_configs_map = { for idx, config in local.sns_configs : idx => config }
}

module "sns" {
  for_each = local.sns_configs_map
  source   = "../modules/SNS"

  identifier = each.value.identifier
  display_name           = each.value.display_name
  protocol               = try(each.value.protocol, null)
  subscription_endpoints = try(each.value.subscription_endpoints, [])
  tags                   = each.value.tags
}

output "sns_arn" {
  value = module.sns["0"].topic_arn
}