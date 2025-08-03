variable "transit_gateway_id" {
  description = "The ID of the shared Transit Gateway"
  type        = string
}

variable "vpc_attachments" {
  description = "Transit Gateway에 연결할 VPC 정보 목록"
  type = list(object({
    vpc_id                 = string
    subnet_ids             = list(string)
    name                   = string
    appliance_mode_support = string
  }))
  default = []
}