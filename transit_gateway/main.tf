# Transit Gateway VPC Attachment 생성
resource "aws_ec2_transit_gateway_vpc_attachment" "vpc_attachment" {
  for_each                                        = { for vpc in var.vpc_attachments : vpc.name => vpc }

  transit_gateway_id                              = var.transit_gateway_id
  vpc_id                                          = each.value.vpc_id
  subnet_ids                                      = each.value.subnet_ids
  appliance_mode_support                          = each.value.appliance_mode_support

  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = {
    Name = each.value.name
  }

  lifecycle {
    ignore_changes = [
      transit_gateway_default_route_table_association,
      transit_gateway_default_route_table_propagation
    ]
  }
}