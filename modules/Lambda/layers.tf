resource "aws_lambda_layer_version" "this" {
  count = var.lambda_layer ? 1 : 0

  layer_name               = "${var.name}-layer"
  compatible_runtimes      = [var.runtime]
  compatible_architectures = var.compatible_architectures
  skip_destroy             = false

  s3_bucket = var.s3_bucket
  s3_key    = var.s3_bucket_layer_key
}
