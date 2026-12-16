output "db_address" {
  value = aws_db_instance.fider.address
}

output "database_url_parameter_name" {
  value = aws_ssm_parameter.database_url.name
}

