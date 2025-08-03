resource "aws_ec2_transit_gateway_vpc_attachment" "vpc_attachment" {
  for_each = { for idx, vpc in var.vpc_attachments : idx => vpc }

  transit_gateway_id                              = var.transit_gateway_id
  vpc_id                                          = each.value.vpc_id
  subnet_ids                                      = each.value.subnet_ids
  appliance_mode_support                          = each.value.appliance_mode_support
  transit_gateway_default_route_table_association = var.transit_gateway_default_route_table_association
  transit_gateway_default_route_table_propagation = var.transit_gateway_default_route_table_propagation

  tags = {
    Name = each.value.name  # 여기서 정의된 Name 값이 출력의 키로 사용됩니다.
  }
}