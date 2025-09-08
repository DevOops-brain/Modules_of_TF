output "whitelist_sg" {
  value       = aws_security_group.sg_service.id
  description = "Fargate Security Group for EFS whitelist"
}

output "desired_count" {
  description = "Number of instances of the task definition."
  value       = var.desired_count
}

output "service_name" {
  value       = aws_ecs_service.ecs_service.name
  description = "The name of the ECS service."
}
