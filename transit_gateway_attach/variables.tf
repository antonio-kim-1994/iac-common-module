variable "transit_gateway_id" {
  description = "ID of the Transit Gateway"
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

variable "transit_gateway_default_route_table_association" {
  description = "Whether to associate with the default route table of the Transit Gateway"
  type        = bool
  default     = false
}

variable "transit_gateway_default_route_table_propagation" {
  description = "Whether to propagate routes to the default route table of the Transit Gateway"
  type        = bool
  default     = false
}