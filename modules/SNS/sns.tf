resource "aws_sns_topic" "topic" {
  name = var.topic_name
}

resource "aws_sns_topic_subscription" "subscription" {
  count     = length(var.subscription_endpoints)
  topic_arn = aws_sns_topic.topic.arn
  protocol  = var.subscription_protocol
  endpoint  = var.subscription_endpoints[count.index]
}