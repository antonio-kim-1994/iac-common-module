output "vpc_attachment_ids" {
  description = "Mapping of VPC names to Transit Gateway Attachment IDs"
  value       = { for attachment in aws_ec2_transit_gateway_vpc_attachment.vpc_attachment : attachment.tags["Name"] => attachment.id }
}