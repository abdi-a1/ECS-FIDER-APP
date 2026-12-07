output "state_bucket_name" {
  description = "Name of the S3 bucket holding Terraform remote state"
  value       = aws_s3_bucket.state.bucket
}

output "github_role_arn" {
  value = aws_iam_role.github_actions.arn
}