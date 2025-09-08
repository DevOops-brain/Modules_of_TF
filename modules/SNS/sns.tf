resource "aws_sns_topic" "topic" {
  name         = "${var.vendor}-${var.project_name}-${var.identifier}-${var.environment}-sns-topic"
  display_name = var.display_name
  tags = merge({
    Name = "${var.vendor}-${var.project_name}-${var.identifier}-${var.environment}-sns-topic"
  }, var.tags)
}

resource "aws_sns_topic_subscription" "subscription" {
  count     = length(var.subscription_endpoints) > 0 ? length(var.subscription_endpoints) : 0
  topic_arn = aws_sns_topic.topic.arn
  protocol  = var.protocol
  endpoint  = var.subscription_endpoints[count.index]
}