variable "project" {
  description = "Project name, used in resource names"
  type        = string
}

variable "environment" {
  description = "Environment name, e.g. dev"
  type        = string
}

variable "cidr_block" {
  description = "IP range for the VPC"
  type        = string
}

variable "availability_zones" {
  description = "Two London data centres, e.g. eu-west-2a and eu-west-2b"
  type        = list(string)
}