output "id" {
  description = "ID Route Table."
  value       = azurerm_route_table.this.id
}

output "name" {
  description = "Nazwa Route Table."
  value       = azurerm_route_table.this.name
}

output "location" {
  description = "Region, w którym utworzono Route Table."
  value       = azurerm_route_table.this.location
}

output "resource_group_name" {
  description = "Nazwa Resource Group Route Table."
  value       = azurerm_route_table.this.resource_group_name
}

output "routes" {
  description = "Lista tras skonfigurowanych w Route Table."
  value       = azurerm_route_table.this.route
}

output "subnet_association_ids" {
  description = "Mapa powiązań subnet → Route Table."
  value       = { for k, v in azurerm_subnet_route_table_association.this : k => v.id }
}
