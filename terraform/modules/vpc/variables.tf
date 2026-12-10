variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["eu-west-2a", "eu-west-2b"]
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "fider"
}

variable "environment" {
  description = "Name of the environment"
  type        = string
  default     = "dev"
}