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

    {
      identifier = "one"
      scan_on_push = false
      image_tag_mutability = "MUTABLE"
      #---- Services specific tags must go here ----#
      tags = {
        Purpose = "Test ECR using terraform"
      }
    },
    {
      identifier = "two"
      scan_on_push = true
      image_tag_mutability = "MUTABLE"
      #---- Services specific tags must go here ----#
      tags = {
        Purpose = "Test ECR using terraform dummy"
      }
    }
  ]

  ecr_configs_map = { for idx, config in local.ecr_configs : idx => config }
}

module "ecr" {
  for_each     = local.ecr_configs_map
  source       = "../modules/ECR"
  identifier = each.value.identifier
  scan_on_push = each.value.scan_on_push
  tags         = each.value.tags
}

output "url" {
  value = module.ecr["0"].repository_url
}