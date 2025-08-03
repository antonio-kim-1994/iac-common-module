output "cluster_id" {
  description = "ID of the ECS Cluster"
  value       = aws_ecs_cluster.this.id
}

output "task_definition_arn" {
  description = "ARN of the ECS Task Definition"
  value       = aws_ecs_task_definition.this.arn
}

#output "service_arn" {
#  description = "ARN of the ECS Service"
#  value       = aws_ecs_service.this.arn
#}