
output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private application subnets."
  value       = aws_subnet.private_subnet[*].id
}

output "database_subnet_ids" {
  description = "IDs of the private database subnets."
  value       = aws_subnet.database[*].id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway."
  value       = aws_internet_gateway.main.id
}

output "vpc_id" {
  description = "Id of the created vpc"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR vlock of the cfreated vpc"
  value       = aws_vpc.main.cidr_block
}

