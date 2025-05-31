module "authorization " {
  source = "./authorization"
  for_each = try(var.settings.authorization, {})
  
  name                    = each.value.name
  express_route_port_name = azurerm_express_route_port.direct.name
  resource_group_name     = var.resource_group_name

}