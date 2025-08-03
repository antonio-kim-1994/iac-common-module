output "route_table_id" {
  value = aws_route_table.this.id
}

output "route_ids" {
  value = aws_route.route[*].id
}

output "route_table_association_ids" {
  value = aws_route_table_association.assoc[*].id
}

output "main_route_table_id" {
  value = aws_route_table.this.id
}