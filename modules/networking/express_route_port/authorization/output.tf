output "id" {
  value       = azurerm_express_route_port_authorization.auth.id
  description = "The ID of the ExpressRoute Port Authorization."
}
output "resource_group_name" {
  value       = var.resource_group_name
  description = "The Resource Group of the ExpressRoute Port Authorization."
}
output "authorization_key" {
  value       = azurerm_express_route_port_authorization.auth.authorization_key
  description = "The Authorization Key of the ExpressRoute Port Authorization."
  sensitive = true
}

output "authorization_use_status" {
  value       = azurerm_express_route_port_authorization.auth.authorization_use_status
  description = "The authorization use status of the ExpressRoute Port Authorization."
}
