output "id" {
  value       = azurerm_express_route_port.direct.id
  description = "Express Route Direct ID"
}
output "resource_group_name" {
  value       = var.resource_group_name
  description = "The Express Route Direct resource group name."
}
output "name" {
  value       = azurerm_express_route_port.direct.name
  description = "Name of the Express Route Direct."
}

output "authorization" {
  value = module.authorization 
}

output "diagnostics" {
  value = module.diagnostics
}
