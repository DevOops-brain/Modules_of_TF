resource "aws_api_gateway_method_settings" "this" {
  # this resource is used to set different confiugrations for different resources in staging.. such as logging and tracing.
  rest_api_id = aws_api_gateway_rest_api.this.id
  stage_name  = aws_api_gateway_stage.this.stage_name
  method_path = "*/*"

  settings {
    metrics_enabled = true
    logging_level = "INFO"
  }
}

resource "aws_api_gateway_stage" "this" {
  rest_api_id   = aws_api_gateway_rest_api.this.id
  deployment_id = aws_api_gateway_deployment.this.id
  stage_name    = lower(var.stage_name)

  xray_tracing_enabled = var.xray_tracing

  depends_on = [
    aws_cloudwatch_log_group.api_gateway_access_log,
    aws_api_gateway_account.this
  ]
}

resource "aws_api_gateway_deployment" "this" {
  rest_api_id = aws_api_gateway_rest_api.this.id

  triggers = {
    redeployment = sha1(jsonencode(aws_api_gateway_rest_api.this.body))
  }

  lifecycle {
    create_before_destroy = true
  }
}