resource "azurerm_express_route_port_authorization" "auth" {
  name                    = var.name
  express_route_port_name = var.express_route_port_name
  resource_group_name     = var.resource_group_name
}