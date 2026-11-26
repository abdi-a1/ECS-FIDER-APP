variable "aws_region" {
  description = "The AWS region to create resources in."
  type        = string
  default     = "eu-west-2"
}

variable "role_name" {
  description = "IAM role GitHub Actions assumes. Deliberately not prefixed fider-"
  type        = string
  default     = "github-actions-fider"
}

variable "allowed_subjects" {
  description = "GitHub OIDC subjects allowed to assume the role (repo + branch)"
  type        = list(string)
}