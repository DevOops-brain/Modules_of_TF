#--------------- ECS Cluster Modlue ---------------#
#
#   For all the required ECS Cluster parameters and their use please follow the official documentation
#   Fargate: https://docs.aws.amazon.com/AmazonECS/latest/developerguide/create-cluster-console-v2.html
#   EC2: https://docs.aws.amazon.com/AmazonECS/latest/developerguide/create-ec2-cluster-console-v2.html
#
# ---------- Points to note ----------
# 1. Update `source` path to the actual path of your module.
# 2. The variables 'vendor', 'project_name' and 'environment' must be set in `.tfvars` if used with distributed environment structure.
# 3. All the required and optional variables will go in locals `cluster_configs` as an object.
# 4. Do not add a suffix 'cluster' in the `name` as it is injected in the resource block.
# 5. 'cluster_configuration' is an object containing all the required configs of the cluster.
# 6. Logging behaviour is set to CloudWatch log group. To change it to S3 add 'log_configuration' block inside 'execute_command_configuration' block and pass necessaey arguments.
# 7. For Loggin Valid values: `NONE`, `DEFAULT`, `OVERRIDE`
#

locals {
  cluster_configs = [
    #---- Cluster one ----#
    {
      name = "${var.vendor}-${var.project_name}-${var.prefix}-${var.environment}-test"
      cluster_configuration = {
        execute_command_configuration = {
          logging = "DEFAULT"
        }
      }
      tags = {
        Purpose = "Test cluster using terraform"
      }
    },
    #---- Cluster one end----#
    
    #---- Cluster one ----#
    {
      name = "${var.vendor}-${var.project_name}-${var.prefix}-${var.environment}-test2"
      cluster_configuration = {
        execute_command_configuration = {
          logging = "NONE"
        }
      }
      tags = {
        Purpose = "Another Test cluster using terraform"
      }
    }
    #---- Cluster one end----#
    
    #------ You can add more in the list like below ------#
  ]

  cluster_configs_map = { for idx, config in local.cluster_configs : config.name => config }
}

module "ecs_cluster" {
  for_each = local.cluster_configs_map
  source = "../modules/ECS_cluster" # Update this path to the actual path of your module

  name = each.value.name
  cluster_configuration = each.value.cluster_configuration
  tags = each.value.tags
}

###-------------- Module outputs --------------###
# Example
# module.ecs_cluster["name-key"].sns_arn
output "cluster_name" {
  value = module.ecs_cluster[local.cluster_configs[0].name].cluster_name
}