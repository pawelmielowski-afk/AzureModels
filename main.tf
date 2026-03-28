module "route_table" {
  source = "./Azure"

  name                = "db-test"
  location            = "swedencentral"
  resource_group_name = "rg-test-funcion"

  bgp_route_propagation_enabled = false

  routes = [
    {
      name           = "route-to-internet-via-firewall"
      address_prefix = "0.0.0.0/0"
      next_hop_type  = "VirtualAppliance"
      next_hop_in_ip_address = "10.0.1.4"
    },
    {
    name                   = "to-public-via-nva"
    address_prefix         = "10.0.0.0/24"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = "10.0.0.1"
  },
   {
    name                   = "to-private-via-nva"
    address_prefix         = "10.0.2.0/24"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = "10.0.3.4" # 10.0.3.4
  }
  ]

  subnet_ids = [
    "",
  ]

  tags = {
    environment = "dev"
    managed_by  = "pm"
    team        = "rodzina"
  }
}

output "route_table_id" {
  value = module.route_table.id
}
