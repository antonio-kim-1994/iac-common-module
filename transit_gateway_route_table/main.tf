resource "aws_ec2_transit_gateway_route_table" "this" {
  transit_gateway_id = var.transit_gateway_id  # TGW ID를 기반으로 라우트 테이블 생성

  tags = {
    Name = var.name
  }
}

resource "aws_ec2_transit_gateway_route" "route" {
  for_each = { for route in var.routes : route.cidr_block => route }

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.this.id
  destination_cidr_block         = each.value.cidr_block
  transit_gateway_attachment_id  = each.value.attachment_id
}

resource "aws_ec2_transit_gateway_route_table_association" "association" {
  for_each = { for vpc in var.vpc_attachments : vpc.name => vpc }

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.this.id
  transit_gateway_attachment_id  = each.value.attachment_id  # VPC Attachment ID
}

resource "aws_ec2_transit_gateway_route_table_propagation" "propagation" {
  count = var.propagation_enabled ? length(var.vpc_attachments) : 0

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.this.id
  transit_gateway_attachment_id  = var.vpc_attachments[count.index].attachment_id
}