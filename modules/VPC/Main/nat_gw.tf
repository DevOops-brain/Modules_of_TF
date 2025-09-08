resource "aws_nat_gateway" "this" {
  count             = var.required_nat_gateway ? var.natgw_count : 0 
  allocation_id     = aws_eip.this[count.index].id
  subnet_id         = aws_subnet.public[count.index].id 
  connectivity_type = var.nat_gw_connectivity_type
  tags = {
    Name = "${lower(var.vendor)}_${lower(var.project_name)}_${lower(var.Environment)}_nat_gateway"
  }
  depends_on = [aws_subnet.private, aws_subnet.public, aws_eip.this]
}

resource "aws_eip" "this" {
  count = var.required_nat_gateway ? var.natgw_count : 0
  tags = {
    Name = "${lower(var.vendor)}-${lower(var.project_name)}_${lower(var.Environment)}_eip"
  }
  depends_on = [aws_internet_gateway.this]
}