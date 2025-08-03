variable "subnet_id" {
  description = "The ID of the Subnet in which the NAT Gateway will be created"
  type        = string
}

variable "name" {
  description = "The name of the NAT Gateway"
  type        = string
}

variable "additional_tags" {
  description = "Additional tags to apply to the NAT Gateway"
  type        = map(string)
  default     = {}
}