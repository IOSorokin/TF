# -----------------------------------------------------------------------------
# VPC
# -----------------------------------------------------------------------------

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = {
    Name        = "${var.project_name}-vpc"
    Project     = var.project_name
    Environment = var.environment
  }
}

# -----------------------------------------------------------------------------
# VM Subnets (one per DC)
# -----------------------------------------------------------------------------

module "subnet_vm_dc1" {
  source = "./modules/network"

  vpc_id            = aws_vpc.main.id
  name              = "dc1-comp1p"
  cidr              = var.subnets["dc1-comp1p"].cidr
  availability_zone = var.subnets["dc1-comp1p"].availability_zone
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

module "subnet_vm_dc2" {
  source = "./modules/network"

  vpc_id            = aws_vpc.main.id
  name              = "dc2-vol51"
  cidr              = var.subnets["dc2-vol51"].cidr
  availability_zone = var.subnets["dc2-vol51"].availability_zone
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

module "subnet_vm_dc3" {
  source = "./modules/network"

  vpc_id            = aws_vpc.main.id
  name              = "dc3-vol52"
  cidr              = var.subnets["dc3-vol52"].cidr
  availability_zone = var.subnets["dc3-vol52"].availability_zone
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

# -----------------------------------------------------------------------------
# Transit Subnets /28 (for TGW attachments, one per DC)
# -----------------------------------------------------------------------------

module "subnet_transit_dc1" {
  source = "./modules/network"

  vpc_id            = aws_vpc.main.id
  name              = "transit-comp1p"
  cidr              = var.transit_subnets["dc1-comp1p"].cidr
  availability_zone = var.transit_subnets["dc1-comp1p"].availability_zone
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

module "subnet_transit_dc2" {
  source = "./modules/network"

  vpc_id            = aws_vpc.main.id
  name              = "transit-vol51"
  cidr              = var.transit_subnets["dc2-vol51"].cidr
  availability_zone = var.transit_subnets["dc2-vol51"].availability_zone
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

module "subnet_transit_dc3" {
  source = "./modules/network"

  vpc_id            = aws_vpc.main.id
  name              = "transit-vol52"
  cidr              = var.transit_subnets["dc3-vol52"].cidr
  availability_zone = var.transit_subnets["dc3-vol52"].availability_zone
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

# -----------------------------------------------------------------------------
# Locals
# -----------------------------------------------------------------------------

locals {
  subnet_ids = {
    "dc1-comp1p" = module.subnet_vm_dc1.subnet_id
    "dc2-vol51"  = module.subnet_vm_dc2.subnet_id
    "dc3-vol52"  = module.subnet_vm_dc3.subnet_id
  }

  transit_subnet_ids = {
    "dc1-comp1p" = module.subnet_transit_dc1.subnet_id
    "dc2-vol51"  = module.subnet_transit_dc2.subnet_id
    "dc3-vol52"  = module.subnet_transit_dc3.subnet_id
  }
}

# -----------------------------------------------------------------------------
# Transit Gateway — connectivity to vtb_mobile VPC (172.31.0.0/16)
# Requires coordination with K2 Cloud — placeholder
# -----------------------------------------------------------------------------

# TODO: Uncomment and configure after TGW ID is provided by vtb_mobile team
#
# resource "aws_ec2_transit_gateway_vpc_attachment" "to_vtbmobile" {
#   transit_gateway_id = "tgw-XXXXXXXX"
#   vpc_id             = aws_vpc.main.id
#   subnet_ids         = values(local.transit_subnet_ids)
#
#   tags = {
#     Name    = "${var.project_name}-tgw-attachment"
#     Project = var.project_name
#   }
# }
#
# resource "aws_route" "to_vtbmobile" {
#   for_each               = local.subnet_ids  # routes in VM subnets
#   route_table_id         = <route_table_id>
#   destination_cidr_block = "172.31.0.0/16"
#   transit_gateway_id     = "tgw-XXXXXXXX"
# }
