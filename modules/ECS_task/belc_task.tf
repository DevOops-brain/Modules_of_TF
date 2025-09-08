resource "aws_cloudwatch_log_group" "task_log" {
  name = "/aws/log/${var.name}"
  tags = var.tags
}

resource "aws_ecs_task_definition" "ecs_task" {
  family                   = var.name
  network_mode             = var.network_mode
  requires_compatibilities = [var.requires_compatibilities]
  cpu                      = var.cpu
  memory                   = var.memory
  execution_role_arn       = aws_iam_role.ecs_task_role.arn
  task_role_arn            = aws_iam_role.ecs_task_role.arn
  tags = var.tags
  container_definitions = jsonencode([
    {
      name      = var.container_name
      image     = var.container_image
      essential = true

      portMappings = [{
        protocol      = "tcp"
        containerPort = var.container_port
      }]

      environment = try(var.container_environment, null)
      secrets     = try(var.container_secrets, null)

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = aws_cloudwatch_log_group.task_log.name
          awslogs-stream-prefix = "ecs"
          awslogs-region        = var.region
        }
      }
    }
  ])
}

locals {
  data = jsondecode(aws_ecs_task_definition.ecs_task.container_definitions)

  container_names = [for container in local.data : container.name]
}