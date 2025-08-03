# 클러스터 관련 변수
variable "cluster_name" {
  description = "Name of the ECS Cluster"
  type        = string
}

# 태스크 정의 관련 변수
variable "family" {
  description = "The family of the task definition"
  type        = string
}

variable "container_definitions_file" {
  description = "Path to the container definitions JSON file"
  type        = string
}

variable "execution_role_arn" {
  description = "ARN of the IAM role that the task uses to pull images and log to CloudWatch"
  type        = string
}

variable "task_role_arn" {
  description = "ARN of the IAM role that tasks can assume"
  type        = string
  default     = ""
}

variable "network_mode" {
  description = "Network mode of the task (e.g., bridge, awsvpc)"
  type        = string
  default     = "awsvpc"
}

variable "cpu" {
  description = "Number of CPU units used by the task"
  type        = string
}

variable "memory" {
  description = "Amount of memory (in MiB) used by the task"
  type        = string
}

variable "requires_compatibilities" {
  description = "Launch types required by the task (e.g., EC2, FARGATE)"
  type        = list(string)
}

# 서비스 관련 변수
variable "service_name" {
  description = "Name of the ECS Service"
  type        = string
}

variable "desired_count" {
  description = "Number of tasks to run"
  type        = number
}

variable "launch_type" {
  description = "Launch type (e.g., EC2, FARGATE)"
  type        = string
  default     = "FARGATE"
}

variable "subnet_ids" {
  description = "List of subnets for ECS service"
  type        = list(string)
}

variable "security_groups" {
  description = "Security groups to attach to the ECS service"
  type        = list(string)
}

variable "assign_public_ip" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to associate with the ECS resources"
  type        = map(string)
  default     = {}
}