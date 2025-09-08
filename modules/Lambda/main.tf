
resource "aws_lambda_function" "lambda_function" {
  image_uri     = var.package_type == "Image" ? var.image_uri : null
  s3_bucket     = var.package_type == "Zip" ? aws_s3_bucket.this[0].id : null
  s3_key        = var.package_type == "Zip" ? var.s3_bucket_key : null
  function_name = var.name
  role          = aws_iam_role.lambda_task_role.arn
  handler       = var.package_type != "Zip" ? null : var.handler
  runtime       = var.package_type != "Zip" ? null : var.runtime
  package_type  = var.package_type
  layers        = var.lambda_layer == true ? [aws_lambda_layer_version.this[0].arn] : null
  # source_code_hash = data.archive_file.lambda_step.output_base64sha256
  memory_size = var.memory_size
  timeout     = var.timeout
  description = var.description


  dynamic "vpc_config" {
    for_each = var.vpc_subnet_ids != null ? [true] : []
    content {
      security_group_ids = [aws_security_group.sg[0].id]
      subnet_ids         = var.vpc_subnet_ids
    }
  }

  dynamic "environment" {
    for_each = length(keys(var.environment_variables)) == 0 ? [] : [true]
    content {
      variables = var.environment_variables
    }
  }

  dynamic "logging_config" {
    # Logging configurations for Lambda function
    for_each = var.logging_enable ? [true] : []

    content {
      log_group             = var.logging_log_group
      log_format            = var.logging_log_format
      application_log_level = var.logging_log_format == "Text" ? null : var.logging_application_log_level
      system_log_level      = var.logging_log_format == "Text" ? null : var.logging_system_log_level
    }
  }
}

resource "aws_s3_bucket" "this" {
  count = var.package_type != "Zip" ? 0 : 1

  bucket = "${var.name}-bucket"
  tags   = var.tags
}