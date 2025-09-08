resource "aws_iam_role" "api_gateway_cloudwatch_role" {
  name               = "${lower(var.maintainer)}-${lower(var.project_name)}-${lower(var.Environment)}-${var.service_name}-role"
  assume_role_policy = data.aws_iam_policy_document.api_gateway_cloudwatch_role.json
}

data "aws_iam_policy_document" "api_gateway_cloudwatch_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["apigateway.amazonaws.com"]
    }
  }
}

resource "aws_iam_role_policy_attachment" "api_gateway" {
  role       = aws_iam_role.api_gateway_cloudwatch_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonAPIGatewayPushToCloudWatchLogs"
}

resource "aws_api_gateway_account" "this" {
  cloudwatch_role_arn = aws_iam_role.api_gateway_cloudwatch_role.arn
  depends_on = [
    aws_iam_role_policy_attachment.api_gateway
  ]
}

resource "aws_cloudwatch_log_group" "api_gateway_access_log" {
  name = "${lower(var.maintainer)}-${lower(var.project_name)}-${lower(var.Environment)}-${var.service_name}-cloudwatch-group"

  retention_in_days = 365
}

#  The below resource grants permission to api gateway to trigger lambda. (this permission is automatically granted when api gateway is created manually, but when it is created with terraform, then it should be mentioned explicitly or else it would throw error)
resource "aws_lambda_permission" "api_gateway_lambda_permission" {
  for_each = toset(var.function_names)
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = each.value
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.this.execution_arn}/*"
}