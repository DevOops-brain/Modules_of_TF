# module "ecr" {
#   source       = "../modules/ECR"
#   name         = "example-repo"
#   scan_on_push = false # set this true if scanning required on every push
#   tags = {
#     Owner       = "vb"
#     Provisioner = "Terraform"
#   }
# }