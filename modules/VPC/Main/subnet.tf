resource "aws_subnet" "public" {
  count             = var.required_public_subnet ? length(var.subnet_cidrs_public) : 0
  vpc_id            = aws_vpc.this[0].id
  cidr_block        = var.subnet_cidrs_public[count.index]
  availability_zone = var.availability_zones_public[count.index]

  tags = {
    Tier = "Public"
    Name = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-public-subnet"
  }
  depends_on = [aws_vpc.this]
}


resource "aws_subnet" "private" {
  count = var.required_private_subnet ? length(var.subnet_cidrs_private) : 0

  vpc_id            = aws_vpc.this[0].id
  cidr_block        = var.subnet_cidrs_private[count.index]
  availability_zone = var.availability_zones_private[count.index]

  tags = {
    Name = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-private-subnet"
    Tier = "Private"
  }
  depends_on = [aws_vpc.this]
}
