# In both the below resources, route section contains Destination and target arguments. Out of both at least one should be present in each route. Therefore each route contains one arg from destination and one from target. Each route should not contain more than one argument from each section.
# 
resource "aws_route_table" "public" {
  count  = var.required_public_route_table ? 1 : 0
  vpc_id = var.vpc_id
  dynamic "route" {
    for_each = var.public_routes
    content {
      #---------Destination--------------
      cidr_block                 = try(route.value.cidr_block, null)
      ipv6_cidr_block            = try(route.value.ipv6_cidr_block, null)
      destination_prefix_list_id = try(route.value.destination_prefix_list_id, null)

      #---------Target-------------------
      carrier_gateway_id        = try(route.value.carrier_gateway_id, null)
      core_network_arn          = try(route.value.core_network_arn, null)
      gateway_id                = try(route.value.gateway_id, null)
      nat_gateway_id            = try(route.value.nat_gateway_id, null)
      transit_gateway_id        = try(route.value.transit_gateway_id, null)
      local_gateway_id          = try(route.value.local_gateway_id, null)
      vpc_endpoint_id           = try(route.value.vpc_endpoint_id, null)
      egress_only_gateway_id    = try(route.value.egress_only_gateway_id, null)
      network_interface_id      = try(route.value.network_interface_id, null)
      vpc_peering_connection_id = try(route.value.vpc_peering_connection_id, null)
    }

  }
  tags = {
    Name = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-public"
  }
}

resource "aws_route_table_association" "public" {
  count = var.required_public_route_table ? var.public_subnet_count : 0

  subnet_id      = var.public_subnet_ids[count.index]
  route_table_id = aws_route_table.public[0].id

  depends_on = [aws_route_table.public]
}

resource "aws_route_table" "private" {
  count  = var.required_private_route_table ? 1 : 0
  vpc_id = var.vpc_id #aws_vpc.this[0].id
  dynamic "route" {
    for_each = var.private_routes
    content {
      #---------Destination--------------
      cidr_block                 = try(route.value.cidr_block, null)
      ipv6_cidr_block            = try(route.value.ipv6_cidr_block, null)
      destination_prefix_list_id = try(route.value.destination_prefix_list_id, null)

      #---------Target-------------------
      carrier_gateway_id        = try(route.value.carrier_gateway_id, null)
      core_network_arn          = try(route.value.core_network_arn, null)
      gateway_id                = try(route.value.gateway_id, null)
      nat_gateway_id            = try(route.value.nat_gateway_id, null)
      transit_gateway_id        = try(route.value.transit_gateway_id, null)
      local_gateway_id          = try(route.value.local_gateway_id, null)
      vpc_endpoint_id           = try(route.value.vpc_endpoint_id, null)
      egress_only_gateway_id    = try(route.value.egress_only_gateway_id, null)
      network_interface_id      = try(route.value.network_interface_id, null)
      vpc_peering_connection_id = try(route.value.vpc_peering_connection_id, null)
    }
  }
  tags = {
    Name = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.Environment)}-private"
  }
}

resource "aws_route_table_association" "private" {
  count = var.required_private_route_table ? var.private_subnet_count : 0

  subnet_id      = var.private_subnet_ids[count.index] 
  route_table_id = aws_route_table.private[0].id
  depends_on     = [aws_route_table.private]
}
