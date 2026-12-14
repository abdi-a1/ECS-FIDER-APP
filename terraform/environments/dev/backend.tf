terraform {
  backend "s3" {
    bucket       = "fider-tfstate-703983099751"
    key          = "dev/terraform.tfstate"
    region       = "eu-west-2"
    use_lockfile = true
  }
} 
    
  