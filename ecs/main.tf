# ECS Cluster 생성
resource "aws_ecs_cluster" "this" {
  name = var.cluster_name

  tags = var.tags
}

# ECS Task Definition 생성
resource "aws_ecs_task_definition" "this" {
  family                   = var.family
  container_definitions    = file(var.container_definitions_file)  # JSON 파일로 컨테이너 정의
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.task_role_arn
  network_mode             = var.network_mode
  cpu                      = var.cpu
  memory                   = var.memory
  requires_compatibilities = var.requires_compatibilities
  tags                     = var.tags
}

## ECS Service 생성 (옵션)
#resource "aws_ecs_service" "this" {
#  name            = var.service_name
#  cluster         = aws_ecs_cluster.this.id
#  task_definition = aws_ecs_task_definition.this.arn
#  desired_count   = var.desired_count
#  launch_type     = var.launch_type
#
#  network_configuration {
#    subnets         = var.subnet_ids
#    security_groups = var.security_groups
#    assign_public_ip = var.assign_public_ip
#  }
#
#  depends_on = [aws_ecs_task_definition.this]
#
#  tags = var.tags
#}