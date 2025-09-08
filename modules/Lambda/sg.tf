resource "aws_security_group" "sg" {
  count       = var.vpc_subnet_ids != null ? 1 : 0
  name        = var.sg_name
  description = "Security group for ${var.name} lambdas."
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.ingress
    content {
      description     = ingress.value.description
      from_port       = ingress.value.port
      to_port         = ingress.value.port
      protocol        = ingress.value.protocol
      cidr_blocks     = try(ingress.value.cidr_blocks, null)
      security_groups = try(ingress.value.security_groups, null)
    }
  }

  dynamic "egress" {
    for_each = var.egress
    content {
      description     = egress.value.description
      from_port       = egress.value.port
      to_port         = egress.value.port
      protocol        = egress.value.protocol
      cidr_blocks     = try(egress.value.cidr_blocks, null)
      security_groups = try(egress.value.security_groups, null)
    }
  }

  # lifecycle {
  #   ignore_changes = [description] # Changing description forces replacement
  # }
}
