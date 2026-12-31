variable "project" {
  description = "Project name, used in resource names"
  type        = string
}

variable "environment" {
    description = "Environment name, e.g. dev"
    type        = string
}

variable "region" {
    description = "The AWS region"
    type        = string
}

variable "image_uri" {
    description = "The URI of the Docker image to use for the ECS service"
    type        = string
}

variable "execution_role_arn" {
    description = "The ARN of the IAM role that the ECS task will assume"
    type        = string
}

variable "task_role_arn" {
    description = "The task role that gives permissions to the ECS task"
    type        = string
}

variable "database_url_arn" {
    description = "The database URL for the application"
    type        = string
}

variable "jwt_secret_arn" {
    description = "The ARN of the secret containing the JWT secret"
    type        = string
}

variable "base_url" {
    description = "The base URL for the application"
    type        = string
}

variable "email_noreply" {
    description = "The noreply email address for the application"
    type        = string
}

variable "smtp_host" {
    description = "The SMTP host for sending emails"
    type        = string
}

variable "app_subnet_ids" {
  description = "Private app subnet IDs the ECS tasks run in"
  type        = list(string)
}

variable "ecs_security_group_id" {
  description = "Security group ID applied to the ECS tasks"
  type        = string
}

variable "target_group_arn" {
  description = "ARN of the ALB target group the service registers tasks into"
  type        = string
}
