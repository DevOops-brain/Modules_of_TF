########--------------- ECR Modlue ---------------#########
#
#  For all the required ECR parameters and their use please follow the official documentation.
#  https://docs.aws.amazon.com/AmazonECR/latest/userguide/repository-create.html
#
# ---------- Points to note ----------
# 1. Update `source` path to the actual path of your module.
# 2. The variables 'vendor', 'project_name' and 'environment' must be set in `.tfvars` if used with distributed environment structure.
# 3. All the required and optional variables will go in locals `ecr_configs` as an object.
# 4. Repository name must start with a letter and can only contain lowercase letters, numbers, hyphens, underscores, and forward slashes.
# 5. Set `scan_on_push` this true if scanning required on every push.
# 6. For `image_tag_mutability` Possible values are 'MUTABLE' or 'IMMUTABLE'.
#

locals {
  ecr_configs = [
    #---- ECR one start----#
    {
      name = "${var.vendor}-${var.project_name}-${var.prefix}-${var.environment}-one"
      scan_on_push = false
      image_tag_mutability = "MUTABLE"
      #---- Services specific tags must go here ----#
      tags = {
        Purpose = "Test ECR using terraform"
      }
    },
    #---- ECR one end----#

    #---- ECR two start ----#
    {
      name = "${var.vendor}-${var.project_name}-${var.prefix}-${var.environment}-two"
      scan_on_push = true
      image_tag_mutability = "MUTABLE"
      #---- Services specific tags must go here ----#
      tags = {
        Purpose = "Test ECR using terraform dummy"
      }
    }
    #---- ECR two end----#
    #------ You can add more in the list like below ------#
  ]

  ecr_configs_map = { for idx, config in local.ecr_configs : config.name => config }
}

module "ecr" {
  for_each     = local.ecr_configs_map
  source       = "../modules/ECR"
  name         = each.value.name
  scan_on_push = each.value.scan_on_push
  tags         = each.value.tags
}

###-------------- Module outputs --------------###
# Example
# module.ecr["name-key"].repository_url
output "url" {
  value = module.ecr["vb-test-some-service-demo-one"].repository_url
}