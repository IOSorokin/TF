# -----------------------------------------------------------------------------
# Provider
# -----------------------------------------------------------------------------

variable "region" {
  description = "K2 Cloud region"
  type        = string
  default     = "ru-msk"
}

variable "access_key" {
  description = "K2 Cloud API access key"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "K2 Cloud API secret key"
  type        = string
  sensitive   = true
}

variable "ec2_endpoint" {
  description = "K2 Cloud EC2 API endpoint"
  type        = string
  default     = "https://ec2.k2.cloud:443"
}

variable "s3_endpoint" {
  description = "K2 Cloud S3 API endpoint"
  type        = string
  default     = "https://s3.k2.cloud:443"
}

# -----------------------------------------------------------------------------
# AMI IDs (fill in after K2 Cloud access)
# -----------------------------------------------------------------------------

variable "ami_ubuntu24" {
  description = "AMI ID for Ubuntu 24.04 LTS"
  type        = string
  default     = "cmi-4EF2D110"
}

variable "ami_oracle_linux9" {
  description = "AMI ID for Oracle Linux 9"
  type        = string
  default     = "cmi-BF8F3AAB"
}

# -----------------------------------------------------------------------------
# Instance types (fill in after K2 Cloud access)
# -----------------------------------------------------------------------------

variable "instance_types" {
  description = "Mapping of vCPU/RAM combos to K2 Cloud instance types"
  type        = map(string)
  default = {
    "1vcpu-8gb"    = "r5.medium"
    "4vcpu-8gb"    = "c5.2large"
    "8vcpu-16gb"   = "c5.4large"
    "12vcpu-48gb"  = "m5.4xlarge"
    "16vcpu-32gb"  = "c5.8large"
    "52vcpu-512gb" = "m5.24large" # Временно 48x192, заменить на dedicated host
  }
}

# -----------------------------------------------------------------------------
# SSH
# -----------------------------------------------------------------------------

variable "ssh_key_name" {
  description = "K2 Cloud SSH key pair name to attach to VMs"
  type        = string
  default     = "pavlenko"
}

variable "ssh_public_key" {
  description = "SSH public key for cloud-init (additional keys)"
  type        = string
  default     = ""
}

variable "forward_password_hash" {
  description = "SHA512 password hash for the 'forward' user in cloud-init"
  type        = string
  sensitive   = true
}

# -----------------------------------------------------------------------------
# Networking
# -----------------------------------------------------------------------------

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "172.21.0.0/16"
}

variable "subnets" {
  description = "VM subnet definitions per DC"
  type = map(object({
    cidr              = string
    availability_zone = string
  }))
  default = {
    dc1-comp1p = {
      cidr              = "172.21.0.0/24"
      availability_zone = "ru-msk-comp1p"
    }
    dc2-vol51 = {
      cidr              = "172.21.1.0/24"
      availability_zone = "ru-msk-vol51"
    }
    dc3-vol52 = {
      cidr              = "172.21.2.0/24"
      availability_zone = "ru-msk-vol52"
    }
  }
}

variable "transit_subnets" {
  description = "Transit subnet definitions per DC (/28, for TGW attachments)"
  type = map(object({
    cidr              = string
    availability_zone = string
  }))
  default = {
    dc1-comp1p = {
      cidr              = "172.21.255.0/28"
      availability_zone = "ru-msk-comp1p"
    }
    dc2-vol51 = {
      cidr              = "172.21.255.32/28"
      availability_zone = "ru-msk-vol51"
    }
    dc3-vol52 = {
      cidr              = "172.21.255.48/28"
      availability_zone = "ru-msk-vol52"
    }
  }
}

# -----------------------------------------------------------------------------
# Tags
# -----------------------------------------------------------------------------

variable "project_name" {
  description = "Project name for resource tagging"
  type        = string
  default     = "vtbm-forward"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "prod"
}
