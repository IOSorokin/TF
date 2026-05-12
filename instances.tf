# -----------------------------------------------------------------------------
# Local values
# -----------------------------------------------------------------------------

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
  }

  cloud_init_ubuntu       = "${path.module}/data/cloud-init/ubuntu.yaml.tpl"
  cloud_init_oracle_linux = "${path.module}/data/cloud-init/oracle-linux.yaml.tpl"

  cloud_init_vars = {
    forward_password_hash = var.forward_password_hash
  }
}

# =============================================================================
# DB Servers (Oracle Linux 9, dedicated hosts)
# =============================================================================

module "fw_dbms1" {
  source = "./modules/vm"

  name              = "FW-DBMS1"
  instance_type     = var.instance_types["52vcpu-512gb"]
  ami_id            = var.ami_oracle_linux9
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.5"
  security_group_ids = [aws_security_group.common.id, aws_security_group.db.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 300, volume_type = "gp2" },
    { device_name = "disk3", size_gb = 2500, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_oracle_linux
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-dbms1"
    fqdn     = "comp-fw-dbms1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "db" })
}

module "fw_dbms2" {
  source = "./modules/vm"

  name              = "FW-DBMS2"
  instance_type     = var.instance_types["52vcpu-512gb"]
  ami_id            = var.ami_oracle_linux9
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.5"
  security_group_ids = [aws_security_group.common.id, aws_security_group.db.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 300, volume_type = "gp2" },
    { device_name = "disk3", size_gb = 2500, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_oracle_linux
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-dbms2"
    fqdn     = "vol1-fw-dbms2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "db" })
}

# =============================================================================
# OCS Gateway
# =============================================================================

module "fw_gw1" {
  source = "./modules/vm"

  name              = "FW-GW1"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.20"
  security_group_ids = [aws_security_group.common.id, aws_security_group.ocs.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-gw1"
    fqdn     = "comp-fw-gw1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "ocs-gateway" })
}

module "fw_gw2" {
  source = "./modules/vm"

  name              = "FW-GW2"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.20"
  security_group_ids = [aws_security_group.common.id, aws_security_group.ocs.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-gw2"
    fqdn     = "vol1-fw-gw2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "ocs-gateway" })
}

# =============================================================================
# OCS Fusion
# =============================================================================

module "fw_fusion1" {
  source = "./modules/vm"

  name              = "FW-Fusion1"
  instance_type     = var.instance_types["12vcpu-48gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.21"
  security_group_ids = [aws_security_group.common.id, aws_security_group.ocs.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-fusion1"
    fqdn     = "comp-fw-fusion1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "ocs-fusion" })
}

module "fw_fusion2" {
  source = "./modules/vm"

  name              = "FW-Fusion2"
  instance_type     = var.instance_types["12vcpu-48gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.21"
  security_group_ids = [aws_security_group.common.id, aws_security_group.ocs.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-fusion2"
    fqdn     = "vol1-fw-fusion2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "ocs-fusion" })
}

module "fw_fusion_arbiter" {
  source = "./modules/vm"

  name              = "FW-Fusion-Arbiter"
  instance_type     = var.instance_types["1vcpu-8gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc3-vol52"]
  private_ip        = "172.21.2.21"
  security_group_ids = [aws_security_group.common.id, aws_security_group.ocs.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 30, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol2-fw-fusion-arbiter"
    fqdn     = "vol2-fw-fusion-arbiter.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "ocs-arbiter" })
}

# =============================================================================
# APP Servers — Spring API (web-oss, web-billing, API)
# =============================================================================

module "fw_app1_1" {
  source = "./modules/vm"

  name              = "FW-APP1_1"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.6"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-app1_1"
    fqdn     = "comp-fw-app1_1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "app-spring" })
}

module "fw_app1_2" {
  source = "./modules/vm"

  name              = "FW-APP1_2"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.6"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-app1_2"
    fqdn     = "vol1-fw-app1_2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "app-spring" })
}

# =============================================================================
# APP Servers — Prebill + Kafka
# =============================================================================

module "fw_app2_1" {
  source = "./modules/vm"

  name              = "FW-APP2_1"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.7"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-app2_1"
    fqdn     = "comp-fw-app2_1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "app-prebill" })
}

module "fw_app2_2" {
  source = "./modules/vm"

  name              = "FW-APP2_2"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.7"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-app2_2"
    fqdn     = "vol1-fw-app2_2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "app-prebill" })
}

# =============================================================================
# APP Servers — Reserve
# =============================================================================

module "fw_app3_1" {
  source = "./modules/vm"

  name              = "FW-APP3_1"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.8"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-app3_1"
    fqdn     = "comp-fw-app3_1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "app-reserve" })
}

module "fw_app3_2" {
  source = "./modules/vm"

  name              = "FW-APP3_2"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.8"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-app3_2"
    fqdn     = "vol1-fw-app3_2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "app-reserve" })
}

# =============================================================================
# Service Provisioning (Forward SP)
# =============================================================================

module "fw_sp1" {
  source = "./modules/vm"

  name              = "FW-SP1"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.22"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-sp1"
    fqdn     = "comp-fw-sp1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "provisioning" })
}

module "fw_sp2" {
  source = "./modules/vm"

  name              = "FW-SP2"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.22"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-sp2"
    fqdn     = "vol1-fw-sp2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "provisioning" })
}

# =============================================================================
# Mediation (Forward TI)
# =============================================================================

module "fw_ti1" {
  source = "./modules/vm"

  name              = "FW-TI1"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.4"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-ti1"
    fqdn     = "comp-fw-ti1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "mediation" })
}

module "fw_ti2" {
  source = "./modules/vm"

  name              = "FW-TI2"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.4"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-ti2"
    fqdn     = "vol1-fw-ti2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "mediation" })
}

# =============================================================================
# Integration — Payments, MNP
# =============================================================================

module "fw_int1" {
  source = "./modules/vm"

  name              = "FW-INT1"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.9"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-int1"
    fqdn     = "comp-fw-int1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "integration" })
}

module "fw_int2" {
  source = "./modules/vm"

  name              = "FW-INT2"
  instance_type     = var.instance_types["16vcpu-32gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.9"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-int2"
    fqdn     = "vol1-fw-int2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "integration" })
}

# =============================================================================
# Monitoring
# =============================================================================

module "fw_monitoring1" {
  source = "./modules/vm"

  name              = "FW-Monitoring1"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.10"
  security_group_ids = [aws_security_group.common.id, aws_security_group.infra.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-monitoring1"
    fqdn     = "comp-fw-monitoring1.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "monitoring" })
}

module "fw_monitoring2" {
  source = "./modules/vm"

  name              = "FW-Monitoring2"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.10"
  security_group_ids = [aws_security_group.common.id, aws_security_group.infra.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-monitoring2"
    fqdn     = "vol1-fw-monitoring2.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "monitoring" })
}

# =============================================================================
# Nginx Load Balancers
# =============================================================================

module "fw_nginx1" {
  source = "./modules/vm"

  name              = "FW-Nginx1"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.12"
  security_group_ids = [aws_security_group.common.id, aws_security_group.infra.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-nginx1a"
    fqdn     = "comp-fw-nginx1a.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "nginx" })
}

module "fw_nginx1b" {
  source = "./modules/vm"

  name              = "FW-Nginx1b"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.14"
  security_group_ids = [aws_security_group.common.id, aws_security_group.infra.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-nginx1b"
    fqdn     = "comp-fw-nginx1b.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "nginx" })
}

module "fw_nginx2a" {
  source = "./modules/vm"

  name              = "FW-Nginx2a"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.12"
  security_group_ids = [aws_security_group.common.id, aws_security_group.infra.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-nginx2a"
    fqdn     = "vol1-fw-nginx2a.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "nginx" })
}

module "fw_nginx2b" {
  source = "./modules/vm"

  name              = "FW-Nginx2b"
  instance_type     = var.instance_types["8vcpu-16gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc2-vol51"]
  private_ip        = "172.21.1.14"
  security_group_ids = [aws_security_group.common.id, aws_security_group.infra.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 200, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol1-fw-nginx2b"
    fqdn     = "vol1-fw-nginx2b.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "nginx" })
}

# =============================================================================
# Backup Server
# =============================================================================

module "fw_backup" {
  source = "./modules/vm"

  name              = "FW-BACKUP"
  instance_type     = var.instance_types["4vcpu-8gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc1-comp1p"]
  private_ip        = "172.21.0.11"
  security_group_ids = [aws_security_group.common.id, aws_security_group.infra.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 4000, volume_type = "gp2" },
    { device_name = "disk3", size_gb = 4000, volume_type = "gp2" },
    { device_name = "disk4", size_gb = 2000, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "comp-fw-backup"
    fqdn     = "comp-fw-backup.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "backup" })
}

# =============================================================================
# Process Arbiter (DC3)
# =============================================================================

module "fw_arbiter" {
  source = "./modules/vm"

  name              = "FW-Arbiter"
  instance_type     = var.instance_types["1vcpu-8gb"]
  ami_id            = var.ami_ubuntu24
  subnet_id         = local.subnet_ids["dc3-vol52"]
  private_ip        = "172.21.2.4"
  security_group_ids = [aws_security_group.common.id, aws_security_group.app.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 30, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_ubuntu
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol2-fw-arbiter"
    fqdn     = "vol2-fw-arbiter.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "arbiter" })
}

# =============================================================================
# DB Observer / Data Guard (Oracle Linux 9, DC3)
# =============================================================================

module "fw_observer" {
  source = "./modules/vm"

  name              = "FW-Observer"
  instance_type     = var.instance_types["4vcpu-8gb"]
  ami_id            = var.ami_oracle_linux9
  subnet_id         = local.subnet_ids["dc3-vol52"]
  private_ip        = "172.21.2.22"
  security_group_ids = [aws_security_group.common.id, aws_security_group.db.id]
  root_volume_size_gb = 32
  extra_volumes = [
    { device_name = "disk2", size_gb = 30, volume_type = "gp2" }
  ]
  key_name            = var.ssh_key_name
  cloud_init_template = local.cloud_init_oracle_linux
  cloud_init_vars = merge(local.cloud_init_vars, {
    hostname = "vol2-fw-observer"
    fqdn     = "vol2-fw-observer.vtbm.net"
  })
  tags = merge(local.common_tags, { Role = "db-observer" })
}
