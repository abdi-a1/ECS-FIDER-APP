output "vpc_id" {
    description = "The ID of the VPC"
    value       = aws_vpc.main.id
}

output "public_subnet_ids" {
    description = "The IDs of the public subnets"
    value       = [aws_subnet.public_a.id, aws_subnet.public_b.id]
}

output "app_subnet_ids" {
    description = "The IDs of the app subnets"
    value       = [aws_subnet.app_a.id, aws_subnet.app_b.id]
}

output "db_subnet_ids" {
    description = "The IDs of the db subnets"
    value       = [aws_subnet.db_a.id, aws_subnet.db_b.id]
}
