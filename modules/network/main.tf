terraform {
  required_providers {
    aws = {
      source = "hc-registry.website.k2.cloud/c2devel/rockitcloud"
    }
  }
}

resource "aws_subnet" "this" {
  vpc_id            = var.vpc_id
  cidr_block        = var.cidr
  availability_zone = var.availability_zone

  tags = merge(var.tags, {
    Name = var.name
  })
}

resource "aws_route_table" "this" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name}-rt"
  })
}

resource "aws_route_table_association" "this" {
  subnet_id      = aws_subnet.this.id
  route_table_id = aws_route_table.this.id
}
