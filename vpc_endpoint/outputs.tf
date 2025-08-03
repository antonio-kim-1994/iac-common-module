variable "vpc_id" {
  description = "엔드포인트와 연결할 VPC의 ID"
  type        = string
}

variable "service_name" {
  description = "VPC 엔드포인트를 위한 AWS 서비스 이름"
  type        = string
}

variable "vpc_endpoint_type" {
  description = "VPC 엔드포인트 유형 (Interface 또는 Gateway)"
  type        = string
  default     = "Interface"
}

variable "subnet_ids" {
  description = "엔드포인트에 대한 서브넷 ID 목록 (Interface 엔드포인트에 필요)"
  type        = list(string)
  default     = []
}

variable "security_group_ids" {
  description = "엔드포인트에 대한 보안 그룹 ID 목록 (Interface 엔드포인트에 필요)"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "VPC 엔드포인트에 할당할 태그"
  type        = map(string)
  default     = {}
}

output "vpc_endpoint_id" {
  description = "VPC 엔드포인트의 ID"
  value       = aws_vpc_endpoint.this.id
}

output "vpc_endpoint_network_interface_ids" {
  description = "VPC 엔드포인트의 네트워크 인터페이스 ID 목록 (Interface 엔드포인트에 적용)"
  value       = aws_vpc_endpoint.this.network_interface_ids
  # `aws_vpc_endpoint.this`는 실제 VPC 엔드포인트 리소스 이름으로 변경 필요
}

output "vpc_endpoint_arn" {
  description = "VPC 엔드포인트의 ARN"
  value       = aws_vpc_endpoint.this.arn
}

output "vpc_endpoint_dns_entries" {
  description = "VPC 엔드포인트의 DNS 항목 (Interface 엔드포인트에 적용)"
  value       = aws_vpc_endpoint.this.dns_entry
}