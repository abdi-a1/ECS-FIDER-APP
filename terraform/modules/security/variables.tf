variable "vpc_id" {
  description = "The ID of the VPC"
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

