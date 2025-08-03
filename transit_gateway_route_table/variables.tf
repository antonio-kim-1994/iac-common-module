# 추가된 변수 정의
variable "name" {
  description = "Transit Gateway의 이름"
  type        = string
}


variable "transit_gateway_id" {
  description = "ID of the Transit Gateway"
  type        = string

  validation {
    condition     = length(var.transit_gateway_id) > 0
    error_message = "transit_gateway_id must not be empty."
  }
}

variable "routes" {
  description = "Transit Gateway 라우트 테이블의 라우트 정보"
  type = list(object({
    cidr_block    = string
    attachment_id = string
  }))
  default = []
}

variable "vpc_attachments" {
  description = "VPC Attachment 리스트"
  type = list(object({
    name          = string
    attachment_id = string
  }))
  default = []
}

variable "propagation_enabled" {
  description = "Enable or disable route table propagation"
  type        = bool
  default     = false
}