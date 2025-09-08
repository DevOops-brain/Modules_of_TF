locals {
  ###------ All the required and optional variables will go here as an object ------###
  sqs_configs = [
    {
      name                = "one_sqs_queue"
      delay_seconds               = 0
      max_message_size            = 262144
      visibility_timeout_seconds  = 120
      receive_wait_time_seconds   = 20
      message_retention_seconds   = 3600
      fifo_queue                  = true
      content_based_deduplication = true
      deadLetterTargetArn         = "arn:aws:sqs:us-east-1:372296823591:test.fifo" # You need to explicitly add the SQS ARN here 
      maxReceiveCount = 1
      
      ### Services specific tags must go here
      tags = {
            Purpose = "Test SQS using terraform"
        }
      create_policy = false # set this to true if SQS policy is required
    },
    
    # You can add more configurations here
    {
      name                = "two_sqs_queue"
      delay_seconds               = 10
      max_message_size            = 131072
      visibility_timeout_seconds  = 60
      receive_wait_time_seconds   = 10
      message_retention_seconds   = 7200
      fifo_queue                  = false
      content_based_deduplication = false
      create_policy = true
      principals = [{
        type        = "*",
        identifiers = ["*"]
      }]
      actions = ["sqs:SendMessage"]
    }
  ]
  sqs_configs_map = { for idx, config in local.sqs_configs : config.name => config }
}

module "sqs" {
  for_each = local.sqs_configs_map
  source   = "../modules/SQS"

  name                       = each.value.name
  delay_seconds              = each.value.delay_seconds
  max_message_size           = each.value.max_message_size
  visibility_timeout_seconds = each.value.visibility_timeout_seconds
  receive_wait_time_seconds  = each.value.receive_wait_time_seconds
  message_retention_seconds  = each.value.message_retention_seconds
  fifo_queue                 = each.value.fifo_queue
  content_based_deduplication = each.value.content_based_deduplication
  deadLetterTargetArn        = try(each.value.deadLetterTargetArn, "")
  maxReceiveCount            = try(each.value.maxReceiveCount, 0)
  tags                       = try(each.value.tags, null)

  ###--- Policy Document configs ---###
  create_policy = each.value.create_policy
  principals = try(each.value.principals, null)
  actions = try(each.value.actions, null)
}

