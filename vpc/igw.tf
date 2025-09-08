resource "aws_internet_gateway" "this" {
  count  = var.create_vpc && local.create_public_subnets ? 1 : 0   
  vpc_id = aws_vpc.this[0].id
  tags = {
    Name = "${lower(var.name)}-igw"
  }
}