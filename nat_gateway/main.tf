resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = var.subnet_id

  tags = merge(
    var.additional_tags,
    {
      Name = var.name
    }
  )
}

resource "aws_eip" "nat_eip" {
}