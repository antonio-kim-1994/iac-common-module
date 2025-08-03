resource "aws_route_table" "this" {
  vpc_id = var.vpc_id

  tags = {
    Name = var.name
  }
}

resource "aws_route" "route" {
  count          = length(var.routes)
  route_table_id = aws_route_table.this.id

  destination_cidr_block = var.routes[count.index].destination_cidr_block

  # gateway_id 또는 nat_gateway_id 중 하나만 설정
  gateway_id         = var.routes[count.index].gateway_id != "" ? var.routes[count.index].gateway_id : null
  nat_gateway_id     = var.routes[count.index].gateway_id == "" && var.routes[count.index].nat_gateway_id != "" ? var.routes[count.index].nat_gateway_id : null
  transit_gateway_id  = var.routes[count.index].transit_gateway_id != "" ? var.routes[count.index].transit_gateway_id : null
}

resource "aws_route_table_association" "assoc" {
  count          = length(var.subnet_ids)
  subnet_id      = var.subnet_ids[count.index]
  route_table_id = aws_route_table.this.id
}