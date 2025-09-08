resource "aws_eip" "this" {
  count = var.create_vpc && var.create_nat_gateway ? 1 : 0
  tags = {
    Name = "${lower(var.name)}-eip"
  }
  depends_on = [aws_internet_gateway.this]
}

resource "aws_nat_gateway" "this" {
  count         = var.create_vpc && var.create_nat_gateway ? 1 : 0
  allocation_id = aws_eip.this[0].id
  subnet_id     = element(aws_subnet.public.*.id, var.create_nat_gateway ? 0 : count.index)


  tags = {
    Name = "${lower(var.name)}-ngw"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_eip.this, aws_internet_gateway.this]
}