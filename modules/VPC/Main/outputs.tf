output "vpc_id" {
  value = var.vpc_required ? aws_vpc.this[0].id : null
}

output "public_subnet_ids" {
  value = var.required_public_subnet ? aws_subnet.public[*].id : null
}

output "private_subnet_ids" {
  value = var.required_private_subnet ? aws_subnet.private[*].id : null
}

output "vpc_cidr" {
  value = var.vpc_required ? aws_vpc.this[0].cidr_block : null
}

output "nat_gateway_id" {
  value = var.required_nat_gateway ? aws_nat_gateway.this[0].id : null
}

output "flow_log_cloudwatch_arn" {
  value = var.flow_log_destination_type == "cloud-watch-logs" ? aws_cloudwatch_log_group.this[0].arn : null
}

output "flow_log_s3_bucket_arn" {
  value = var.flow_log_destination_type == "s3" ? aws_s3_bucket.flow_log_bucket[0].arn : null
}

output "internet_gateway_id" {
  value = var.igw_required ? aws_internet_gateway.this[0].id : null
}
