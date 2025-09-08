# Important Note:
#   There are two separate sub modules in the modules folder... one belongs to route table and its associated resources and other one is for VPC and all other resources.
#   When working with this module, you just have to change within two local blocks only... i.e vpc_configs_map and route_configs_map
#   
# Requirements.txt:
#   This section includes just flags, through which you can handle which resources to create.
# 
# Subnets.tf:
#   There are separate variables of cidr range and az for both public and private.
#   Each cidr corresponds to az at same index, so just add subents and its az as per the requirements and that number of subnets will be created automatically. 
#  
# Flow_log.tf:
#   flow_log_traffic_type | valid values are "ACCEPT" or "REJECT" or "ALL"
#   flow_log_destination_type | valid values are "cloud-watch-logs", "s3", "kinesis-data-firehose".
#   flow_log_log_group_class | valid values are "STANDARD" or "INFREQUENT_ACCESS"
#
# VPC_Endpoint.tf
#    There are two separate variables for interface and gateway endpoint type. You just have to specify the endpoint services in each category as per the requirement.
#    Interface endpoints require Security Group, so define the service and its related ingress and egress rules in 'interface_vpc_endpoint_sg_rules' variable. 

locals {
  vpc_configs = [
    {
      identifier = "vpc"
      Environment = var.environment                         # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
      vendor = var.vendor                                   # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
      project_name = var.project_name                       # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
      #-------------requirements------------
      vpc_required                 = true
      required_public_subnet       = true
      required_private_subnet      = true
      required_public_route_table  = true
      required_private_route_table = true
      igw_required                 = true
      required_nat_gateway         = true
      flow_log_required            = true
      required_vpc_endpoint        = true

      #-------------vpc.tf--------------
      ipv4_cidr_block      = "11.0.0.0/16"
      enable_dns_support   = true
      enable_dns_hostnames = true

      #------------subnet.tf------------
      subnet_cidrs_public        = var.subnet_cidrs_public
      subnet_cidrs_private       = var.subnet_cidrs_private
      availability_zones_public  = ["us-east-1a", "us-east-1b", "us-east-1c"]
      availability_zones_private = ["us-east-1a", "us-east-1b", "us-east-1c"]

      #------------igw.tf----------------

      #------------nat_gw.tf-------------
      nat_gw_connectivity_type = "public"
      natgw_count              = 3

      #------------flow_log.tf-----------
      flow_log_traffic_type     = "ALL"
      flow_log_destination_type = "s3"
      flow_log_log_group_class  = "STANDARD"
      flow_log_retention_period = ""

      #------------vpc_endpoint.tf--------
      interface_vpc_endpoint_services = ["com.amazonaws.us-east-1.ec2", "com.amazonaws.us-east-1.s3", "com.amazonaws.us-east-1.ecs"]
      gateway_vpc_endpoint_services   = []
      interface_vpc_endpoint_sg_rules = {
        "com.amazonaws.us-east-1.ec2" = {
          ingress_rules = [
            {
              description = "Allow HTTPS",
              from_port   = 443,
              to_port     = 443,
              protocol    = "tcp",
              cidr_blocks = ["0.0.0.0/0"]
            }
          ],
          egress_rules = [
            {
              description = "Allow all outbound traffic",
              from_port   = 0,
              to_port     = 0,
              protocol    = "-1",
              cidr_blocks = ["0.0.0.0/0"]
            }
          ]
        },
        "com.amazonaws.us-east-1.s3" = {
          ingress_rules = [
            {
              description = "Allow SSH",
              from_port   = 22,
              to_port     = 22,
              protocol    = "tcp",
              cidr_blocks = ["0.0.0.0/0"]
            }
          ],
          egress_rules = [
            {
              description = "Allow all outbound traffic",
              from_port   = 0,
              to_port     = 0,
              protocol    = "-1",
              cidr_blocks = ["0.0.0.0/0"]
            }
          ]
        }
      }
    }
  ]
  vpc_configs_map = { for idx, config in local.vpc_configs : config.identifier => config }
}

locals {
  route_configs = [
    {
      identifier = "route"
      Environment = var.environment                         # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
      vendor = var.vendor                                   # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
      project_name = var.project_name                       # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
      #--------- requirements -----------
      required_private_route_table = true
      required_public_route_table  = true

      #------------routes.tf-------------
      public_routes = [
        {
          cidr_block = "0.0.0.0/0"
          gateway_id = module.vpc["vpc"].internet_gateway_id
        },
        {
          cidr_block = module.vpc["vpc"].vpc_cidr
          gateway_id = "local"
        }
      ]
      private_routes = [
        {
          cidr_block     = "0.0.0.0/0"
          nat_gateway_id = module.vpc["vpc"].nat_gateway_id
        },
        {
          cidr_block = module.vpc["vpc"].vpc_cidr
          gateway_id = "local"
        }
      ]
      vpc_id             = module.vpc["vpc"].vpc_id
      public_subnet_ids  = module.vpc["vpc"].public_subnet_ids
      private_subnet_ids = module.vpc["vpc"].private_subnet_ids
    }
  ]
  route_configs_map = { for idx, config in local.route_configs : config.identifier => config }
}

# Do not modify the below block
locals {
  public_subnet_count  = length(local.vpc_configs[0].subnet_cidrs_public)
  private_subnet_count = length(local.vpc_configs[0].subnet_cidrs_private)
}

# Do not modify the below block
module "vpc" {
  for_each = local.vpc_configs_map
  source   = "../modules/VPC/Main"

  identifier = "vpc"
  Environment = var.environment                         # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
  vendor = var.vendor                                   # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
  project_name = var.project_name                       # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
  
  #------------ required --------------
  vpc_required         = each.value.vpc_required
  igw_required         = each.value.igw_required
  required_nat_gateway = each.value.required_nat_gateway
  flow_log_required    = each.value.flow_log_required

  #-------------vpc.tf--------------
  ipv4_cidr_block      = each.value.ipv4_cidr_block
  enable_dns_support   = each.value.enable_dns_support
  enable_dns_hostnames = each.value.enable_dns_hostnames

  #------------subnet.tf------------
  required_public_subnet     = each.value.required_public_subnet
  required_private_subnet    = each.value.required_private_subnet
  subnet_cidrs_public        = each.value.subnet_cidrs_public
  subnet_cidrs_private       = each.value.subnet_cidrs_private
  availability_zones_public  = each.value.availability_zones_public
  availability_zones_private = each.value.availability_zones_private

  #------------igw.tf----------------

  #------------nat_gw.tf-------------
  nat_gw_connectivity_type = each.value.nat_gw_connectivity_type
  natgw_count              = each.value.natgw_count

  #------------flow_log.tf-----------
  flow_log_traffic_type     = each.value.flow_log_traffic_type
  flow_log_destination_type = each.value.flow_log_destination_type
  flow_log_log_group_class  = each.value.flow_log_log_group_class
  flow_log_retention_period = each.value.flow_log_retention_period

  #------------vpc_endpoint.tf--------
  interface_vpc_endpoint_services = each.value.interface_vpc_endpoint_services
  gateway_vpc_endpoint_services   = each.value.gateway_vpc_endpoint_services
  interface_vpc_endpoint_sg_rules = each.value.interface_vpc_endpoint_sg_rules
}

# Do not modify the below block
module "route" {
  for_each = local.route_configs_map
  source   = "../modules/VPC/Route"

  identifier = "vpc"
  Environment = var.environment                         # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
  vendor = var.vendor                                   # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
  project_name = var.project_name                       # in this case it will be passed through tfvars or the default value be taken in absence of tfvars
  
  #---------- requirements ----------
  required_public_route_table  = each.value.required_public_route_table
  required_private_route_table = each.value.required_private_route_table

  #----------- routes.tf ------------
  public_subnet_count  = local.public_subnet_count
  private_subnet_count = local.private_subnet_count
  public_routes        = each.value.public_routes
  private_routes       = each.value.private_routes
  public_subnet_ids    = each.value.public_subnet_ids
  private_subnet_ids   = each.value.private_subnet_ids
  vpc_id               = each.value.vpc_id
}

