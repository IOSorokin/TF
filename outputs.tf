# -----------------------------------------------------------------------------
# Network
# -----------------------------------------------------------------------------

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "Map of VM subnet name to subnet ID"
  value       = local.subnet_ids
}

output "transit_subnet_ids" {
  description = "Map of transit subnet name to subnet ID"
  value       = local.transit_subnet_ids
}

# -----------------------------------------------------------------------------
# Security Groups
# -----------------------------------------------------------------------------

output "security_group_ids" {
  description = "Map of SG role to SG ID"
  value = {
    common = aws_security_group.common.id
    db     = aws_security_group.db.id
    app    = aws_security_group.app.id
    ocs    = aws_security_group.ocs.id
    infra  = aws_security_group.infra.id
  }
}

# -----------------------------------------------------------------------------
# VM IPs
# -----------------------------------------------------------------------------

output "vm_ips" {
  description = "Map of VM name to private IP"
  value = {
    "FW-DBMS1"          = module.fw_dbms1.private_ip
    "FW-DBMS2"          = module.fw_dbms2.private_ip
    "FW-GW1"            = module.fw_gw1.private_ip
    "FW-GW2"            = module.fw_gw2.private_ip
    "FW-Fusion1"        = module.fw_fusion1.private_ip
    "FW-Fusion2"        = module.fw_fusion2.private_ip
    "FW-Fusion-Arbiter" = module.fw_fusion_arbiter.private_ip
    "FW-APP1_1"         = module.fw_app1_1.private_ip
    "FW-APP1_2"         = module.fw_app1_2.private_ip
    "FW-APP2_1"         = module.fw_app2_1.private_ip
    "FW-APP2_2"         = module.fw_app2_2.private_ip
    "FW-APP3_1"         = module.fw_app3_1.private_ip
    "FW-APP3_2"         = module.fw_app3_2.private_ip
    "FW-SP1"            = module.fw_sp1.private_ip
    "FW-SP2"            = module.fw_sp2.private_ip
    "FW-TI1"            = module.fw_ti1.private_ip
    "FW-TI2"            = module.fw_ti2.private_ip
    "FW-INT1"           = module.fw_int1.private_ip
    "FW-INT2"           = module.fw_int2.private_ip
    "FW-Monitoring1"    = module.fw_monitoring1.private_ip
    "FW-Monitoring2"    = module.fw_monitoring2.private_ip
    "FW-Nginx1a"        = module.fw_nginx1.private_ip
    "FW-Nginx1b"        = module.fw_nginx1b.private_ip
    "FW-Nginx2a"        = module.fw_nginx2a.private_ip
    "FW-Nginx2b"        = module.fw_nginx2b.private_ip
    "FW-BACKUP"         = module.fw_backup.private_ip
    "FW-Arbiter"        = module.fw_arbiter.private_ip
    "FW-Observer"       = module.fw_observer.private_ip
  }
}

# -----------------------------------------------------------------------------
# S3
# -----------------------------------------------------------------------------

output "s3_bucket_name" {
  description = "S3 bucket name for document scans"
  value       = aws_s3_bucket.docs.bucket
}
