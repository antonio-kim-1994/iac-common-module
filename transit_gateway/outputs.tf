output "transit_gateway_id" {
  description = "Transit Gateway의 ID"
  value       = var.transit_gateway_id
}

output "vpc_attachment_ids" {
  description = "VPC Attachment IDs for each TGW"
  value       = { for name, attachment in aws_ec2_transit_gateway_vpc_attachment.vpc_attachment : name => attachment.id }
}