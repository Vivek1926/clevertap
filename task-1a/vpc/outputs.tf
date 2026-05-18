output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.vpc.id
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.vpc.cidr_block
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

output "nat_gateway_ids" {
  description = "The IDs of the NAT Gateways"
  value       = [for nat_gw in aws_nat_gateway.nat_gw : nat_gw.id]
}

output "nat_eip_addresses" {
  description = "The Elastic IP addresses for the NAT Gateways"
  value       = [for eip in aws_eip.nat_eip : eip.public_ip]
}

output "public_subnet_ids" {
  description = "The IDs of the public subnets"
  value       = [for subnet in aws_subnet.public_subnet : subnet.id]
}

output "public_subnet_cidr_blocks" {
  description = "The CIDR blocks of the public subnets"
  value       = [for subnet in aws_subnet.public_subnet : subnet.cidr_block]
}

output "private_subnet_ids" {
  description = "The IDs of the private subnets"
  value       = [for subnet in aws_subnet.private_subnet : subnet.id]
}

output "private_subnet_cidr_blocks" {
  description = "The CIDR blocks of the private subnets"
  value       = [for subnet in aws_subnet.private_subnet : subnet.cidr_block]
}

output "database_subnet_ids" {
  description = "The IDs of the database subnets"
  value       = [for subnet in aws_subnet.database_subnet : subnet.id]
}

output "database_subnet_cidr_blocks" {
  description = "The CIDR blocks of the database subnets"
  value       = [for subnet in aws_subnet.database_subnet : subnet.cidr_block]
}

output "database_route_table_ids" {
  description = "The IDs of the database route tables"
  value       = [for rt in aws_route_table.database_rt : rt.id]
}

output "public_route_table_id" {
  description = "The ID of the public route table"
  value       = aws_route_table.public_rt.id
}

output "private_route_table_ids" {
  description = "The IDs of the private route tables"
  value       = [for rt in aws_route_table.private_rt : rt.id]
}

output "kms_key_arn" {
  description = "The ARN of the KMS key"
  value       = aws_kms_key.main.arn
}

output "vpc_flow_logs_s3_bucket_id" {
  description = "The ID of the S3 bucket for VPC flow logs"
  value       = aws_s3_bucket.vpc_flow_logs.id
}

output "vpc_flow_logs_s3_bucket_arn" {
  description = "The ARN of the S3 bucket for VPC flow logs"
  value       = aws_s3_bucket.vpc_flow_logs.arn
}
