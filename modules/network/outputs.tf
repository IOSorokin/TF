output "subnet_id" {
  description = "ID of the created subnet"
  value       = aws_subnet.this.id
}

output "route_table_id" {
  description = "ID of the route table"
  value       = aws_route_table.this.id
}
