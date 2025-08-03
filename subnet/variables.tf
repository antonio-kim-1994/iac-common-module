variable "name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "cidr_block" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "tags" {
  description = "공통 태그 설정 (project, environment, owner, maintainer, etc)"
  type        = map(string)
  default = {
    Project     = ""
    Environment = ""
    Owner       = ""
    Maintainer  = ""
    ManagedBy   = "terraform"
    Description = ""
  }
}

variable "additional_tags" {
  type        = map(string)
  default     = {}
}