resource "aws_security_group" "sg_service" {
  name        = "${var.project_name}-${var.Environment}-${var.prefix}-service-sg"
  description = "Security group for ECS service."
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = try(var.ingress, null)
    content {
      description     = ingress.value.description
      from_port       = ingress.value.port
      to_port         = ingress.value.port
      protocol        = try(ingress.value.protocol, null) 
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

  lifecycle {
    ignore_changes = [description] # Changing description forces replacement
  }
}
