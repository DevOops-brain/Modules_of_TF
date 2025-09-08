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

variable "identifier" {
  type    = string
  default = "vb"
}


# ------------- routes.tf -----------------

variable "required_public_route_table" {
  type    = bool
  default = false
}

variable "public_subnet_count" {
  type = number
  default = 0
}

variable "private_subnet_count" {
  type = number
  default = 0
}

variable "public_routes" {
  type = list(object({
    cidr_block                 = optional(string)
    ipv6_cidr_block            = optional(string)
    destination_prefix_list_id = optional(string)
    carrier_gateway_id         = optional(string)
    core_network_arn           = optional(string)
    egress_only_gateway_id     = optional(string)
    gateway_id                 = optional(string)
    local_gateway_id           = optional(string)
    nat_gateway_id             = optional(string)
    network_interface_id       = optional(string)
    transit_gateway_id         = optional(string)
    vpc_endpoint_id            = optional(string)
    vpc_peering_connection_id  = optional(string)
  }))
  description = "List of routes to be added to the route table"
  default     = null
}

variable "required_private_route_table" {
  type    = bool
  default = false
}

variable "private_routes" {
  type = list(object({
    cidr_block                 = optional(string)
    ipv6_cidr_block            = optional(string)
    destination_prefix_list_id = optional(string)
    carrier_gateway_id         = optional(string)
    core_network_arn           = optional(string)
    egress_only_gateway_id     = optional(string)
    gateway_id                 = optional(string)
    local_gateway_id           = optional(string)
    nat_gateway_id             = optional(string)
    network_interface_id       = optional(string)
    transit_gateway_id         = optional(string)
    vpc_endpoint_id            = optional(string)
    vpc_peering_connection_id  = optional(string)
  }))
  description = "List of routes to be added to the route table"
  default     = null
}

variable "public_subnet_ids" {
  type = list
  default = []
}

variable "private_subnet_ids" {
  type = list
  default = []
}

variable "vpc_id" {
  type = string
  default = null
}