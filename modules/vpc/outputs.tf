output "vpc_id" {
  value = aws_vpc.main_vpc.id # Output the ID of the main VPC
}

output "public_subnet_ids" {
  value = aws_subnet.public_subnet[*].id # Using splat operator to output all public subnet IDs
}

output "private_subnet_ids" {
  value = aws_subnet.private_subnet[*].id # Using splat operator to output all private subnet IDs
}