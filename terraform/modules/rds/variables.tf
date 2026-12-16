variable "project" {
  description = "Project name, used in resource names"
  type        = string
}

variable "environment" {
  description = "Environment name, e.g. dev"
  type        = string
}

variable "db_subnet_ids" {
    description = "List of subnet IDs for the RDS database"
    type        = list(string) 
}

variable "rds_sg_id" {
    description = "ID of the security group for the RDS database"
    type        = string
}
