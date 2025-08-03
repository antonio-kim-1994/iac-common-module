variable "ami" {
  description = "The AMI to use for the instance"
  type        = string
}

variable "instance_type" {
  description = "The instance type to use for the instance"
  type        = string
}

variable "subnet_id" {
  description = "The subnet ID in which the instance will be launched"
  type        = string
}

variable "security_groups" {
  description = "Security groups to associate with the instance"
  type        = list(string)
}

variable "ec2_name" {
  description = "Name tag for the instance"
  type        = string
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address with the instance"
  type        = bool
  default     = false  # 기본값은 false
}

variable "key_name" {
  description = "The name of the key pair to associate with the instance"
  type        = string
  default     = ""  # Optional key name
}