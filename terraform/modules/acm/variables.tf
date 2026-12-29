variable "domain_name" {
  description = "The domain name for the ACM certificate."
  type        = string 
}

variable "validation_method" {
  description = "The validation method for the ACM certificate (DNS or EMAIL)."
  type        = string
  default     = "DNS"
}

variable "hosted_zone_id" {
  description = "Route 53 hosted zone ID that holds the validation records"
  type        = string
}

variable "environment" {
  description = "The environment for tagging purposes."
  type        = string
}

variable "project" {
  description = "Project name, used in resource names"
  type        = string
}
