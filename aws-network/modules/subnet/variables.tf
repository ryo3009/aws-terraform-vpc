variable "name" {
  type        = string
  description = "Name tag for the subnet and its route table."
}

variable "vpc_id" {
  type        = string
  description = "VPC ID the subnet belongs to."
}

variable "cidr_block" {
  type        = string
  description = "CIDR block for the subnet."
}

variable "availability_zone" {
  type        = string
  description = "Availability Zone for the subnet."
}

variable "map_public_ip_on_launch" {
  type        = bool
  description = "Auto-assign a public IP on launch. Set true for the public subnet."
  default     = false
}
