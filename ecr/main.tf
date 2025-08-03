resource "aws_ecr_repository" "this" {
  for_each = { for service in var.service_list : service.name => service if service.createEcr}

  name                 = "${var.service_env}/${each.value.name}"
  image_tag_mutability = var.image_tag_mutability
  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  tags = merge({Environment = var.service_env, Project = var.service_name}, var.tags)
}

resource "aws_ecr_lifecycle_policy" "this" {
  for_each = { for name, ecr in aws_ecr_repository.this : name => ecr }

  #  repository       = aws_ecr_repository.this.name
  repository       =  each.value.name
  policy           = var.lifecycle_policy
  depends_on       = [aws_ecr_repository.this]
}