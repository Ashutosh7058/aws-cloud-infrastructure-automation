output "vpc_id" {
  description = "ID of the AWS VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block of the AWS VPC"
  value       = aws_vpc.main.cidr_block
}
