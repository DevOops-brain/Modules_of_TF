###-------------- Cluster Configuration --------------### 
# module "ecs_cluster" {
#   source = "../modules/ECS_cluster"

#   name = "demo-cluster"

# ### Add Cluster configs here ###
#   cluster_configuration = {
#     execute_command_configuration = {
#       logging = "OVERRIDE"
#       log_configuration = {
#         # cloud_watch_log_group_name = "/aws/log/${local.project}_cluster_${var.env}"
#       }
#     }
#   }
# }

## ECS service for admin ###
# module "ecs_service" {
#   source = "../modules/ECS_service"

#   # -------------- Service -----------------
#   service_name                       = "admin"
#   vpc_id                             = module.vpc.vpc_id
#   cluster                            = module.ecs_cluster.cluster_name
#   task_definition                    = module.ecs_task_admin.task_arn
#   desired_count                      = 1 ## edit as per project requirement
#   deployment_minimum_healthy_percent = 100
#   deployment_maximum_percent         = 200
#   launch_type                        = "FARGATE"
#   scheduling_strategy                = "REPLICA"
#   subnets                            = module.vpc.private_subnet_ids
#   assign_public_ip                   = false # other possible valuse "true", Apply as per application requirement
#   platform_version                   = "1.4.0"
#   force_new_deployment               = true
#   container_port                     = 80
#   prefix_list_ids                    = module.vpc.s3_prefix_list
#   cluster_name                       = module.ecs_cluster.cluster_name
#   target_group_arn                   = module.alb_admin.alb_target_group_arn
#   max_capacity                       = var.env == "dev" || var.env == "stg" ? 1 : 25
#   min_capacity                       = var.env == "dev" || var.env == "stg" ? 1 : 2
#   enable_execute_command             = true
#   tag-project_name = "preorder"

#   service_ingress_sg = [
#     {
#       port        = 80,
#       description = "traffic from vpc",
#       protocol    = "tcp",
#       cidr_blocks = [module.vpc.vpc_cidr]
#   }]

#   service_egress_sg = [{
#     port        = 0,
#     description = "anywhere",
#     protocol    = "-1",
#     cidr_blocks = ["0.0.0.0/0"]
#     },
#     {
#       port        = 0,
#       description = "anywhere",
#       protocol    = "-1",
#       cidr_blocks = [module.vpc.vpc_cidr]
#   }]
#   depends_on = [
#     module.ecs_task_admin,
#     module.alb_admin
#   ]
# }