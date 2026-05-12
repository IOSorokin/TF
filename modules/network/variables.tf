variable "vpc_id" {
  description = "VPC ID to create subnet in"
  type        = string
}

variable "name" {
  description = "Subnet name"
  type        = string
}

variable "cidr" {
  description = "Subnet CIDR block"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone"
  type        = string
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}
