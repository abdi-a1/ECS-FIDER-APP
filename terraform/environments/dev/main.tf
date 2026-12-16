module "vpc" {
  source = "../../modules/vpc"

  cidr_block         = var.cidr_block
  availability_zones = var.availability_zones
  project            = var.project
  environment        = var.environment

}

module "security" {
  source = "../../modules/security"

  project     = var.project
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
}

module "ecr" {
  source = "../../modules/ecr"
}

module "iam" {
  source = "../../modules/iam"

  project     = var.project
  environment = var.environment

}

module "rds" {
  source = "../../modules/rds"

  project       = var.project
  environment   = var.environment
  db_subnet_id = [module.vpc.db_subnet_id]
  rds_sg_id     = module.security.rds_sg_id
}