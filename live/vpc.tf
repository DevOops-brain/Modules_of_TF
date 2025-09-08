# module "vpc" {
#   source                     = "../modules/vpc"
#   name                       = "vb-test-vpc"
#   vpc_cidr                   = "10.0.0.0/16" ## vpc cidr
#   create_vpc                 = true
#   availability_zones_public  = slice(data.aws_availability_zones.available.names[*], 0, 3)
#   availability_zones_private = slice(data.aws_availability_zones.available.names[*], 0, 3)
#   create_nat_gateway         = false
#   public_subnets             = ["10.0.0.0/19", "10.0.32.0/19", "10.0.64.0/19"]    ## public subnets modules
#   private_subnets            = ["10.0.96.0/19", "10.0.128.0/19", "10.0.160.0/19"] ## private subnets modules
# }