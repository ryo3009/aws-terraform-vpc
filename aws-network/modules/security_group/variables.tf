variable "name" {
  type        = string
  description = "Name of the security group."
}

variable "vpc_id" {
  type        = string
  description = "VPC ID the security group belongs to."
}

variable "ingress_rules" {
  description = "Ingress rules. Empty by default, so nothing is open inbound."
  type = list(object({
    description = optional(string, "")
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = []
}

variable "egress_rules" {
  description = "Egress rules. Empty by default, so nothing is open outbound."
  type = list(object({
    description = optional(string, "")
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = []
}
