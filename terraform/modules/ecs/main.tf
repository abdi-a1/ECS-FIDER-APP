resource "aws_ecs_cluster" "fider" {
  name = "${var.project}-${var.environment}-cluster"

  tags = {
    Name = "${var.project}-${var.environment}-cluster"
  }
}
resource "aws_cloudwatch_log_group" "fider" {
  name              = "/ecs/${var.project}-${var.environment}"
  retention_in_days = 7

  tags = {
    Name = "/ecs/${var.project}-${var.environment}"
  }
}

resource "aws_ecs_task_definition" "fider" {
  family                   = "${var.project}-${var.environment}-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = 512
  memory                   = 1024
  execution_role_arn       = var.execution_role_arn
  task_role_arn           = var.task_role_arn
  
runtime_platform {
  cpu_architecture = "ARM64"
  operating_system_family = "LINUX"
}

  container_definitions = jsonencode([
    {
      name      = "${var.project}-${var.environment}-container"
      image     = var.image_uri
      essential = true
      portMappings = [
        {
          containerPort = 3000
          hostPort      = 3000
          protocol      = "tcp"
        }
      ]

      environment = [                         
        { name = "BASE_URL", value = var.base_url },
        { name = "EMAIL_NOREPLY", value = var.email_noreply },
        { name = "EMAIL_SMTP_HOST", value = var.smtp_host }
      ]

      secrets = [                             
        { name = "DATABASE_URL", valueFrom = var.database_url_arn },
        { name = "JWT_SECRET", valueFrom = var.jwt_secret_arn }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options   = {
          awslogs-group         = aws_cloudwatch_log_group.fider.name
          awslogs-region        = var.region
          awslogs-stream-prefix = "${var.project}-${var.environment}"
        }
      }
    }
  ])
}

resource "aws_ecs_service" "fider" {
  name            = "${var.project}-${var.environment}-service"
  cluster         = aws_ecs_cluster.fider.id
  task_definition = aws_ecs_task_definition.fider.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = var.app_subnet_ids
    security_groups  = [var.ecs_security_group_id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.target_group_arn
    container_name   = "${var.project}-${var.environment}-container"
    container_port   = 3000
  }

}