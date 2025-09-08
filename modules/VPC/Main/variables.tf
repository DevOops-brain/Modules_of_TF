#--------common variables----------

variable "project_name" {
  type    = string
  default = "project"
}

variable "Environment" {
  type    = string
  default = "test"
}

variable "vendor" {
  type    = string
  default = "vb"
}

# ------------- vpc.tf --------------

variable "vpc_required" {
  type    = bool
  default = false
}

variable "ipv4_cidr_block" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
  default     = "10.0.0.0/16"
}

variable "enable_dns_support" {
  description = "Should be true to enable DNS support in the VPC"
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Should be true to enable DNS hostnames in the Default VPC"
  type        = bool
  default     = false
}

# ------------ subnets.tf --------------

variable "required_public_subnet" {
  type    = bool
  default = false
}

variable "subnet_cidrs_public" {
  description = "Subnet CIDRs for public subnets (length must match configured availability_zones)"
  default     = []
  type        = list(string)
}

variable "availability_zones_public" {
  description = "AZs in this region to use"
  default     = ["us-east-1a", "us-east-1c"]
  type        = list(string)
}

variable "required_private_subnet" {
  type    = bool
  default = false
}

variable "subnet_cidrs_private" {
  description = "Subnet CIDRs for private subnets (length must match configured availability_zones)"
  default     = []
  type        = list(string)
}

variable "availability_zones_private" {
  description = "AZs in this region to use"
  default     = ["us-east-1a", "us-east-1c", "us-east-1b", "us-east-1d"]
  type        = list(string)
}

# ------------- igw.tf ---------------

variable "igw_required" {
  type    = bool
  default = false
}

# ------------- natgw.tf --------------

variable "required_nat_gateway" {
  description = "Should be true if you want to provision a required shared NAT Gateway across all of your private networks"
  type        = bool
  default     = false
}

variable "nat_gw_connectivity_type" {
  type    = string
  default = "Public"
}

variable "natgw_subnet_ids" {
  type = list
  default = []
}

variable "natgw_count" {
  type = number
  default = 1
}

# ------------- flow_log.tf -------------

variable "flow_log_required" {
  type    = bool
  default = false
}

variable "flow_log_traffic_type" {
  type    = string
  default = "ALL"
}

variable "flow_log_destination_type" {
  type    = string
  default = "s3"
}

variable "flow_log_log_group_class" {
  type    = string
  default = null
}

variable "flow_log_retention_period" {
  type    = string
  default = null
}

# --------------- vpc_endpoint.tf ----------------

variable "required_vpc_endpoint" {
  type    = bool
  default = false
}

variable "vpc_endpoint_type" {
  type    = list(string)
  default = ["Interface"]
}

variable "interface_vpc_endpoint_services" {
  type    = list(string)
  default = null
}

variable "gateway_vpc_endpoint_services" {
  type    = list(string)
  default = null
}

variable "interface_vpc_endpoint_sg_rules" {
  type = map(object({
    ingress_rules = list(object({
      description = string
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
    egress_rules = list(object({
      description = string
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  }))
  default = {}
}

variable "private_dns_enabled" {
  type    = bool
  default = false
}































# variable "internet_gw" {
#   type    = string
#   default = ""
# }

# variable "vpc_name" {
#   description = "Name of the VPC"
#   type        = string
#   default     = ""
# }





















# # variable "region" {
# #   type = string

# # }




# variable "task_role_arn" {
#   type    = list(string)
#   default = []
# }

# variable "s3_endpoint" {
#   type    = bool
#   default = false
# }

# variable "cloud_watch_endpoint" {
#   type    = bool
#   default = false
# }

# variable "ssm_endpoint" {
#   type    = bool
#   default = false
# }

# variable "secrets_manager_endpoint" {
#   type    = bool
#   default = false
# }

# variable "ses_endpoint" {
#   type    = bool
#   default = false
# }

# variable "sns_endpoint" {
#   type    = bool
#   default = false
# }

# variable "sqs_endpoint" {
#   type    = bool
#   default = false
# }

# variable "ses_ingress_sg" {
#   default = [{}]
#   type    = any
# }

# variable "ses_egress_sg" {
#   default = [{}]
#   type    = any
# }

# variable "cloud_watch_endpoint_sns" {
#   type    = bool
#   default = false
# }

# # variable "tag-project_name"{
# #    type = string
# #  }
















# variable "flow_log_destination_arn" {
#   type    = string
#   default = null
# }





# variable "vpc_endpoint_sg_ingress" {
#   default = [{}]
#   type    = any
# }

# variable "vpc_endpoint_sg_egress" {
#   default = [{}]
#   type    = any
# }

variable "identifier" {
  type    = string
  default = null
}











# variable "public_routes" {
#   type = list(object({
#     cidr_block                 = optional(string)
#     ipv6_cidr_block            = optional(string)
#     destination_prefix_list_id = optional(string)
#     carrier_gateway_id         = optional(string)
#     core_network_arn           = optional(string)
#     egress_only_gateway_id     = optional(string)
#     gateway_id                 = optional(string)
#     local_gateway_id           = optional(string)
#     nat_gateway_id             = optional(string)
#     network_interface_id       = optional(string)
#     transit_gateway_id         = optional(string)
#     vpc_endpoint_id            = optional(string)
#     vpc_peering_connection_id  = optional(string)
#   }))
#   description = "List of routes to be added to the route table"
#   default = null
# }

# variable "private_routes" {
#   type = list(object({
#     cidr_block                 = optional(string)
#     ipv6_cidr_block            = optional(string)
#     destination_prefix_list_id = optional(string)
#     carrier_gateway_id         = optional(string)
#     core_network_arn           = optional(string)
#     egress_only_gateway_id     = optional(string)
#     gateway_id                 = optional(string)
#     local_gateway_id           = optional(string)
#     nat_gateway_id             = optional(string)
#     network_interface_id       = optional(string)
#     transit_gateway_id         = optional(string)
#     vpc_endpoint_id            = optional(string)
#     vpc_peering_connection_id  = optional(string)
#   }))
#   description = "List of routes to be added to the route table"
#   default = null
# }

# # Useful links:
#   # this could be further simplified / computed using cidrsubnet() etc.
#   # https://www.terraform.io/docs/configuration/interpolation.html#cidrsubnet-iprange-newbits-netnum- 



# # Example value:
# # var.interface_vpc_endpoint_sg_rules = {
# #   "com.amazonaws.us-east-1.s3" = {
# #     ingress_rules = [
# #       { description = "Allow HTTPS", from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
# #     ],
# #     egress_rules = [
# #       { description = "Allow all outbound traffic", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }
# #     ]
# #   },
# #   "com.amazonaws.us-east-1.ec2" = {
# #     ingress_rules = [
# #       { description = "Allow SSH", from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
# #     ],
# #     egress_rules = [
# #       { description = "Allow all outbound traffic", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }
# #     ]
# #   }
# # }

