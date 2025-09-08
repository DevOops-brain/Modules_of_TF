resource "aws_internet_gateway" "this" {
  count  = var.igw_required ? 1 : 0
  vpc_id = aws_vpc.this[0].id
  tags = {
    Name = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-igw"
  }
  depends_on = [aws_vpc.this]
}