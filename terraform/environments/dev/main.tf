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
  db_subnet_ids = module.vpc.db_subnet_ids
  rds_sg_id     = module.security.rds_sg_id
}

module "ecs" {
  source      = "../../modules/ecs"
  project     = var.project
  environment = var.environment
  region      = var.region

  image_uri          = "${module.ecr.repository_url}:056729c"
  execution_role_arn = module.iam.execution_role_arn
  task_role_arn      = module.iam.task_role_arn
  database_url_arn   = module.rds.database_url_arn
  jwt_secret_arn     = module.rds.jwt_secret_arn
  app_subnet_ids     = module.vpc.app_subnet_ids
  ecs_security_group_id = module.security.ecs_sg_id
  target_group_arn      = module.alb.target_group_arn

  depends_on = [module.alb]

  base_url      = "https://fider.abdirahman.co.uk"
  email_noreply = var.email_noreply
  smtp_host     = var.smtp_host
}


module "alb" {
  source = "../../modules/alb"

  project               = var.project
  environment           = var.environment
  vpc_id                = module.vpc.vpc_id
  public_subnets_ids    = module.vpc.public_subnet_ids
  alb_security_group_id = module.security.alb_sg_id
  certificate_arn       = module.acm.certificate_arn

}

module "acm" {
  source         = "../../modules/acm"
  project        = var.project
  environment    = var.environment
  domain_name    = "fider.abdirahman.co.uk"
  hosted_zone_id = "Z03200802RZ6C5MUVL7CH"

}