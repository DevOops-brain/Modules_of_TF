resource "aws_ecs_service" "ecs_service" {
  name                               = "${var.project_name}-${var.Environment}-${lower(var.prefix)}-service"
  cluster                            = var.cluster
  task_definition                    = var.task_definition
  desired_count                      = var.desired_count
  deployment_minimum_healthy_percent = var.deployment_minimum_healthy_percent
  deployment_maximum_percent         = var.deployment_maximum_percent
  launch_type                        = var.launch_type
  scheduling_strategy                = var.scheduling_strategy
  platform_version                   = var.platform_version
  force_new_deployment               = var.force_new_deployment
  enable_execute_command             = var.enable_execute_command

  network_configuration {
    security_groups  = [aws_security_group.sg_service.id]
    subnets          = var.subnets
    assign_public_ip = var.assign_public_ip
  }

  dynamic "load_balancer" {
    for_each = var.load_balancer_tg_arn != null ? [""] : []
    content {
      target_group_arn = var.load_balancer_tg_arn
      container_name   = "${lower(var.Environment)}-${var.service_name}"
      container_port   = var.container_port
    }
  }

  lifecycle {
    ignore_changes = [ task_definition ]
  }
}
