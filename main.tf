terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hc-registry.website.k2.cloud/c2devel/rockitcloud"
      version = "~> 25.4"
    }
  }
}

# Ensure child modules use the same provider (not hashicorp/aws)
# All aws_* resources are handled by c2devel/rockitcloud

provider "aws" {
  region     = var.region
  access_key = var.access_key
  secret_key = var.secret_key

  endpoints {
    ec2 = var.ec2_endpoint
    s3  = var.s3_endpoint
  }
}
