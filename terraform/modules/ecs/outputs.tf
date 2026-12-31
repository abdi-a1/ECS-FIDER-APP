output "cluster_name" {
    description = "The name of the ECS cluster"
    value       = aws_ecs_cluster.fider.name 
}

output "task_definition_arn" {
    description = "The ARN of the ECS task definition"
    value       = aws_ecs_task_definition.fider.arn
}

