#---------------------- ECR Registory ----------------------#
resource "aws_ecr_repository" "this" {
  name                 = "${var.vendor}-${var.project_name}-${var.identifier}-${var.environment}-repo"
  image_tag_mutability = var.image_tag_mutability

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  tags = merge({
    Name = "${var.vendor}-${var.project_name}-${var.identifier}-${var.environment}"
  }, var.tags)
}