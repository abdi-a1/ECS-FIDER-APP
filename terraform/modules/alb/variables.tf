variable "alb_security_group_id" {
  description = "Security group ID for the ALB"
  type        = string
  
}

variable "public_subnets_ids" {
  description = "List of public subnet IDs for the ALB"
  type        = list(string)
  
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
  
}

variable "certificate_arn" {
  description = "ARN of the SSL certificate for HTTPS"
  type        = string
  
}

variable "project" {
  description = "Project name, used in resource names"
  type        = string
  
}

variable "environment" {
  description = "Environment name, e.g. dev"
  type        = string
  
}

