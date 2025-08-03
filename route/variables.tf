variable "name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "routes" {
  description = "List of routes"
  type = list(object({
    destination_cidr_block = string
    gateway_id             = optional(string, "")
    nat_gateway_id         = optional(string, "")
    transit_gateway_id     = optional(string, "")
  }))
  default = []
}

variable "subnet_ids" {
  type = list(string)
  default = []
}

