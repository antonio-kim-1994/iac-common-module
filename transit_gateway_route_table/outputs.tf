output "transit_gateway_route_table_id" {
  description = "Transit Gateway 라우트 테이블의 ID"
  value       = aws_ec2_transit_gateway_route_table.this.id
}

output "propagated_attachments" {
  description = "List of propagated attachments"
  value       = var.propagation_enabled ? { for idx, attachment in var.vpc_attachments : attachment.name => aws_ec2_transit_gateway_route_table_propagation.propagation[idx].id } : {}
}