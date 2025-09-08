#-----------------------------------------------Comments------------------------------------------------------------------------

# 1. In "traffic_type" argument valid values are "ACCEPT", "REJECT", "ALL".
# 2. In "log_destination_type" argument valid values are "cloud-watch-logs", "s3", "kinesis-data-firehose".
# 3. If "log_destination_type" is s3 then only bucket will be created. Similarly, for iam-role if log_destination_type should be cloud-watch-logs

#-----------------------------------------------Comments------------------------------------------------------------------------
resource "aws_flow_log" "flow_log" {
  count                = var.flow_log_required ? 1 : 0
  vpc_id               = aws_vpc.this[0].id
  traffic_type         = var.flow_log_traffic_type
  log_destination_type = var.flow_log_destination_type
  log_destination      = var.flow_log_destination_type == "s3" ? aws_s3_bucket.flow_log_bucket[0].arn : aws_cloudwatch_log_group.this[0].arn #var.flow_log_destination_arn
  iam_role_arn         = var.flow_log_destination_type == "cloud-watch-logs" ? aws_iam_role.flowlog_to_cloudwatch_role[0].arn : null
  depends_on           = [aws_cloudwatch_log_group.this, aws_s3_bucket.flow_log_bucket]
}

resource "aws_s3_bucket" "flow_log_bucket" {
  count  = var.flow_log_destination_type == "s3" ? 1 : 0
  bucket = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-flow-logs"
}

resource "aws_cloudwatch_log_group" "this" {
  count             = var.flow_log_destination_type == "cloud-watch-logs" ? 1 : 0
  name              = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-flow-logs-log-group"
  log_group_class   = var.flow_log_log_group_class
  retention_in_days = var.flow_log_retention_period
}

resource "aws_iam_role" "flowlog_to_cloudwatch_role" {
  count = var.flow_log_destination_type == "cloud-watch-logs" ? 1 : 0
  name  = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-flow-logs-iam-role"

  assume_role_policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Effect" : "Allow",
        "Action" : [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams"
        ],
        "Resource" : [
          "arn:aws:logs:*:*:log-group:/aws/vpc-flow-logs/*",
          "arn:aws:logs:*:*:log-group:/aws/vpc-flow-logs/*:log-stream:*"
        ]
      }
    ]
    }
  )
}