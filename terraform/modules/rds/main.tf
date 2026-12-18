resource "aws_db_subnet_group" "fider" {
  name       = "${var.project}-${var.environment}-db-subnets"
  subnet_ids = var.db_subnet_ids

  tags = {
    Name = "${var.project}-${var.environment}-db-subnets"
  }
}

resource "random_password" "db" {
  length           = 16
  special          = false
}

resource "random_password" "jwt" {
  length  = 32
  special = false
}

resource "aws_db_instance" "fider" {
    identifier           = "${var.project}-${var.environment}-db"
    engine               = "postgres"
    engine_version       = "17"
    instance_class       = "db.t4g.micro"
    allocated_storage    = 20
    storage_type        = "gp3"
    storage_encrypted     = true

    db_name              = "fider"
    username             = "postgres"
    password             = random_password.db.result

    db_subnet_group_name = aws_db_subnet_group.fider.name
    vpc_security_group_ids  = [var.rds_sg_id]
    publicly_accessible   = false
    multi_az              = false

    backup_retention_period = 1
    skip_final_snapshot  = true

    tags = {
        Name = "${var.project}-${var.environment}-db"
    }
}

resource "aws_ssm_parameter" "database_url" {
  name        = "/${var.project}/${var.environment}/DATABASE_URL"
  type        = "SecureString"
  value       = "postgres://postgres:${random_password.db.result}@${aws_db_instance.fider.address}:5432/fider?sslmode=require"
}

resource "aws_ssm_parameter" "jwt_secret" {
  name  = "/${var.project}/${var.environment}/JWT_SECRET"
  type  = "SecureString"
  value = random_password.jwt.result
}

