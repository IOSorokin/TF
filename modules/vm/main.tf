terraform {
  required_providers {
    aws = {
      source = "hc-registry.website.k2.cloud/c2devel/rockitcloud"
    }
  }
}

resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  private_ip             = var.private_ip
  vpc_security_group_ids = var.security_group_ids
  key_name               = var.key_name != "" ? var.key_name : null

  user_data = templatefile(var.cloud_init_template, var.cloud_init_vars)

  root_block_device {
    volume_size = var.root_volume_size_gb
    volume_type = var.root_volume_type
  }

  dynamic "ebs_block_device" {
    for_each = var.extra_volumes
    content {
      device_name = ebs_block_device.value.device_name
      volume_size = ebs_block_device.value.size_gb
      volume_type = ebs_block_device.value.volume_type
    }
  }

  tags = merge(var.tags, {
    Name = var.name
  })
}
