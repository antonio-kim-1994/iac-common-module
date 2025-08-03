output "repository_url" {
  description = "URL of the ECR repository"
  value       = { for url, ecr in aws_ecr_repository.this : url => ecr.repository_url}
}

output "repository_name" {
  description = "Name of the ECR repository"
  value       = { for name, ecr in aws_ecr_repository.this : name => ecr.name}
}