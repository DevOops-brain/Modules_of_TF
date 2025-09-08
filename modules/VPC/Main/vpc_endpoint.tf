resource "aws_vpc_endpoint" "interface_vpc_endpoint" {
  count               = length(var.interface_vpc_endpoint_services)
  vpc_id              = aws_vpc.this[0].id
  vpc_endpoint_type   = "Interface"
  service_name        = var.interface_vpc_endpoint_services[count.index]
  private_dns_enabled = var.private_dns_enabled
  security_group_ids  = [aws_security_group.vpc_endpoint_sg[count.index].id]
}

resource "aws_vpc_endpoint" "gateway_vpc_endpoint" {
  count             = length(var.gateway_vpc_endpoint_services)
  vpc_id            = aws_vpc.this[0].id
  vpc_endpoint_type = "Gateway"
  service_name      = var.gateway_vpc_endpoint_services[count.index]
}

resource "aws_security_group" "vpc_endpoint_sg" {
  count       = length(var.interface_vpc_endpoint_services)
  name        = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-interface-endpoint-sg-${count.index}"
  description = "Security group for Interface VPC Endpoint ${var.interface_vpc_endpoint_services[count.index]}"
  vpc_id      = aws_vpc.this[0].id

  dynamic "ingress" {
    for_each = lookup(var.interface_vpc_endpoint_sg_rules, var.interface_vpc_endpoint_services[count.index], {
      ingress_rules = [
        {
          description = "Allow SSH",
          from_port   = 22,
          to_port     = 22,
          protocol    = "tcp",
          cidr_blocks = ["0.0.0.0/0"]
        }
      ],
      egress_rules = [
        {
          description = "Allow all outbound traffic",
          from_port   = 0,
          to_port     = 0,
          protocol    = "-1",
          cidr_blocks = ["0.0.0.0/0"]
        }
      ]
    }).ingress_rules
    content {
      description = ingress.value.description
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  dynamic "egress" {
    for_each = lookup(var.interface_vpc_endpoint_sg_rules, var.interface_vpc_endpoint_services[count.index], {
      ingress_rules = [
        {
          description = "Allow SSH",
          from_port   = 22,
          to_port     = 22,
          protocol    = "tcp",
          cidr_blocks = ["0.0.0.0/0"]
        }
      ],
      egress_rules = [
        {
          description = "Allow all outbound traffic",
          from_port   = 0,
          to_port     = 0,
          protocol    = "-1",
          cidr_blocks = ["0.0.0.0/0"]
        }
      ]
    }).egress_rules
    content {
      description = egress.value.description
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
    }
  }
}


