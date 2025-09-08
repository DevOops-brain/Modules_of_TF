#---------------------- ECR Registory ----------------------#
resource "aws_ecr_repository" "this" {
  name                 = lower(var.name)
  image_tag_mutability = var.image_tag_mutability

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  tags = merge({
    Name = lower(var.name)
  }, var.tags)
}