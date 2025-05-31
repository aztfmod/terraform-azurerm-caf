global_settings = {
  default_region = "region1"
  regions = {
    region1 = "australiaeast"
  }
}
resource_groups = {
  vm_region1 = {
    name = "example-express-route-re1"
  }
}

express_route_port = {
  port1 = {
    name = "exmaple-port1"
    resource_group_key = "vm_region1"
    bandwidth_in_gbps = 10 
    encapsulation = Dot1Q
    peering_location = "Airtel-Chennai-CLS"
  }
}