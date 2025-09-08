resource "aws_vpc" "this" {
  count                = var.vpc_required ? 1 : 0
  cidr_block           = var.ipv4_cidr_block
  enable_dns_support   = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  tags = {
    Name = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-vpc"
  }
}

