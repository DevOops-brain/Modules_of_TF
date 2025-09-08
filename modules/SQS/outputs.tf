output "sqs_arn" {
  value = aws_sqs_queue.this.arn
#   value = {for idx, queue in aws_sqs_queue.this : idx => queue.arn}
}

output "sqs_id" {
  value = aws_sqs_queue.this.id
}
