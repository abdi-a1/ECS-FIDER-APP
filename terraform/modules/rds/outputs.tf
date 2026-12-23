output "db_address" {
  value = aws_db_instance.fider.address
}

output "database_url_parameter_name" {
  value = aws_ssm_parameter.database_url.name
}

output "jwt_secret_arn" {
  value = aws_ssm_parameter.jwt_secret.arn
}

output "database_url_arn" {
  value = aws_ssm_parameter.database_url.arn
}