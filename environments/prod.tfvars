# K2 Cloud credentials — fill in after access is granted
# access_key = ""
# secret_key = ""

region       = "ru-msk"
ec2_endpoint = "https://ec2.k2.cloud:443"
s3_endpoint  = "https://s3.k2.cloud:443"

# AMI IDs — fill in after K2 Cloud access
ami_ubuntu24      = "cmi-29B93B9F"   # vtbm-ubuntu-srv-24.04-14042026 (cloud-init fixed)
ami_oracle_linux9 = "cmi-947C2711"  # vtbm-Oracle-Linux9-x64

# Instance types — fill in after K2 Cloud access
instance_types = {
  "1vcpu-8gb"    = "r5.medium"
  "4vcpu-8gb"    = "c5.2large"
  "8vcpu-16gb"   = "c5.4large"
  "12vcpu-48gb"  = "m5.4xlarge"
  "16vcpu-32gb"  = "c5.8large"
  "52vcpu-512gb" = "m5.24large" # Временно 48x192, заменить на dedicated host
}

# SSH keys (registered in K2 Cloud)
ssh_key_name = "pavlenko"

# Network
vpc_cidr = "172.21.0.0/16"

subnets = {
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

transit_subnets = {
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

# Project
project_name = "vtbm-forward"
environment  = "prod"
