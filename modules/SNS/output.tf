output "topic_arn" {
  value = aws_sns_topic.topic.arn
}

# output "topic_arn" {
#   value = {for idx, config in aws_sns_topic.topic : idx => config.arn}
# }

output "topic_name" {
  value = aws_sns_topic.topic.name
}

# output "topic_name" {
#   value = {for idx, config in aws_sns_topic.topic : idx => config.name}
# }

# output "topic_name" {
#   value = aws_sns_topic.topic != null ? {for idx, config in aws_sns_topic.topic : idx => config.name} : {}
# }