terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.69.1"
    }
  }
}

provider "aws" {
  region = "eu-west-2"

  default_tags {
    tags = { 
      Project     = "fider"
      Environment = "dev"
      ManagedBy   = "terraform"
    } 
  } 
} 