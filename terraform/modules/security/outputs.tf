output "alb_sg_id" {
  description = "ID of the load balancer security group"
  value       = aws_security_group.alb.id
}

output "ecs_sg_id" {
  description = "ID of the containers security group"
  value       = aws_security_group.ecs.id
}

output "rds_sg_id" {
  description = "ID of the database security group"
  value       = aws_security_group.rds.id
}