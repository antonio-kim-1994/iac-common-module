#variable "repository_name" {
#  description = "Name of the ECR repository"
#  type        = string
#}

variable "image_tag_mutability" {
  description = "Whether to allow mutable or immutable tags"
  type        = string
  default     = "MUTABLE"  # 기본값은 변경 가능한 태그
}

variable "scan_on_push" {
  description = "Whether to scan images on push"
  type        = bool
  default     = false
}

variable "lifecycle_policy" {
  description = "ECR lifecycle policy in JSON format"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to associate with the ECR repository"
  type        = map(string)
  default     = {}
}

variable "service_name" {
  description = "Service Name"
  type        = string
  default = ""
}

variable "service_env" {
  description = "Service ENV"
  type        = string
  default = ""
}

variable "service_list" {
  description = "Service List for creating services with recursive"
  type        = list(object(
    {
      name: string
      namespace: string
      gitUrl: string
      dnsName: string
      createDns: bool
      createEcr: bool
    }
  ))
  default     = []
}