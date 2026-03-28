variable "name" {
  description = "Nazwa Route Table."
  type        = string
}

variable "location" {
  description = "Region Azure, w którym zostanie utworzona Route Table."
  type        = string
}

variable "resource_group_name" {
  description = "Nazwa Resource Group, w której zostanie utworzona Route Table."
  type        = string
}

variable "bgp_route_propagation_enabled" {
  description = "Czy propagacja tras BGP jest włączona. Domyślnie true."
  type        = bool
  default     = true
}

variable "routes" {
  description = "Lista tras do dodania do Route Table."
  type = list(object({
    name                   = string
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = optional(string)
  }))
  default = []

  validation {
    condition = alltrue([
      for r in var.routes :
      contains(
        ["VirtualNetworkGateway", "VnetLocal", "Internet", "VirtualAppliance", "None"],
        r.next_hop_type
      )
    ])
    error_message = "next_hop_type musi być jedną z wartości: VirtualNetworkGateway, VnetLocal, Internet, VirtualAppliance, None."
  }

  validation {
    condition = alltrue([
      for r in var.routes :
      r.next_hop_type != "VirtualAppliance" || (
        r.next_hop_in_ip_address != null && r.next_hop_in_ip_address != ""
      )
    ])
    error_message = "next_hop_in_ip_address jest wymagany, gdy next_hop_type = VirtualAppliance."
  }
}

variable "subnet_ids" {
  description = "Lista ID subnetów, które zostaną powiązane z tą Route Table."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Mapa tagów przypisanych do zasobów."
  type        = map(string)
  default     = {}
}
