variable "name" {
  description = "VM hostname"
  type        = string
}

variable "instance_type" {
  description = "K2 Cloud instance type"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the OS image"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID to place the VM in"
  type        = string
}

variable "private_ip" {
  description = "Static private IP address"
  type        = string
}

variable "security_group_ids" {
  description = "List of security group IDs"
  type        = list(string)
}

variable "root_volume_size_gb" {
  description = "Root volume size in GB"
  type        = number
  default     = 32
}

variable "root_volume_type" {
  description = "Root volume type"
  type        = string
  default     = "gp2"
}

variable "extra_volumes" {
  description = "Additional EBS volumes to attach"
  type = list(object({
    device_name = string
    size_gb     = number
    volume_type = string
  }))
  default = []
}

variable "cloud_init_template" {
  description = "Path to cloud-init template file"
  type        = string
}

variable "cloud_init_vars" {
  description = "Variables for cloud-init template"
  type        = map(string)
  default     = {}
}

variable "key_name" {
  description = "SSH key pair name registered in K2 Cloud"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Additional tags for the instance"
  type        = map(string)
  default     = {}
}
