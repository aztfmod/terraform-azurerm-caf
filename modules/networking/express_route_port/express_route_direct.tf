resource "azurecaf_name" "direct" {
  name          = var.settings.name
  resource_type = "azurerm_express_route_port"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  //passthrough   = var.global_settings.passthrough
  passthrough = true // passthrough until azurecaf_name support for azurerm_express_route_port
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_express_route_port" "direct" {

  name                  = azurecaf_name.direct.result
  resource_group_name   = var.resource_group_name
  location              = var.location
  tags                  = local.tags
  bandwidth_in_gbps     = var.settings.bandwidth_in_gbps
  encapsulation         = var.settings.encapsulation
  peering_location      = var.settings.peering_location
  billing_type          = try(var.settings.billing_type,null)

  dynamic "identity" {
    for_each = try(var.settings.identity,null) != null ? [var.settings.identity]:[]
    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }

  dynamic "link1" {
    for_each = try(var.settings.link1,null)!=null?var.settings.link1:{}
    content {
      admin_enabled = try(link1.value.admin_enabled,false)
      macsec_cipher = try(link1.value.macsec_cipher,"GcmAes128")
      macsec_cak_keyvault_secret_id = can(link1.value.macsec_cak.keyvault_secret_id)? each.value.macsec_cak.keyvault_secret_id : data.azurerm_key_vault_secret.link1_cak[link1.key].id
      macsec_ckn_keyvault_secret_id = can(link1.value.macsec_cnk.keyvault_secret_id)? each.value.macsec_cnk.keyvault_secret_id : data.azurerm_key_vault_secret.link1_cnk[link1.key].id
      macsec_sci_enabled = try(link1.value.macsec_sci_enabled,false)
    }
  }


  dynamic "link2" {
    for_each = try(var.settings.link2,null)!=null?var.settings.link2:{}
    content {
      admin_enabled = try(link2.value.admin_enabled,false)
      macsec_cipher = try(link2.value.macsec_cipher,"GcmAes128")
      macsec_cak_keyvault_secret_id = can(link2.value.macsec_cak.keyvault_secret_id)? each.value.macsec_cak.keyvault_secret_id : data.azurerm_key_vault_secret.link2_cak[link2.key].id
      macsec_ckn_keyvault_secret_id = can(link2.value.macsec_cnk.keyvault_secret_id)? each.value.macsec_cnk.keyvault_secret_id : data.azurerm_key_vault_secret.link2_cnk[link2.key].id
      macsec_sci_enabled = try(link2.value.macsec_sci_enabled,false)
    }
  }

  lifecycle {
    ignore_changes = [ 
      name,
      resource_group_name,
      location,
      bandwidth_in_gbps,
      encapsulation,
      peering_location
     ]
  }
  
}

data "azurerm_key_vault_secret" "link1_cak" {
  for_each = try(var.settings.link1,null)!=null?var.settings.link1:{}

  name         = each.value.macsec_cak.secrect_name
  key_vault_id = var.keyvaults[try(each.value.keyvault.lz_key, each.value.lz_key, var.client_config.landingzone_key)][try(each.value.keyvault.key, each.value.keyvault_key)].id
  
}

data "azurerm_key_vault_secret" "link2_cak" {
  for_each = try(var.settings.link2,null)!=null?var.settings.link2:{}

  name         = each.value.macsec_cak.secrect_name
  key_vault_id = var.keyvaults[try(each.value.keyvault.lz_key, each.value.lz_key, var.client_config.landingzone_key)][try(each.value.keyvault.key, each.value.keyvault_key)].id
  
}


data "azurerm_key_vault_secret" "link1_cnk" {
  for_each = try(var.settings.link1,null)!=null?var.settings.link1:{}

  name         = each.value.macsec_cnk.secrect_name
  key_vault_id = var.keyvaults[try(each.value.keyvault.lz_key, each.value.lz_key, var.client_config.landingzone_key)][try(each.value.keyvault.key, each.value.keyvault_key)].id
  
}

data "azurerm_key_vault_secret" "link2_cnk" {
  for_each = try(var.settings.link2,null)!=null?var.settings.link2:{}

  name         = each.value.macsec_cnk.secrect_name
  key_vault_id = var.keyvaults[try(each.value.keyvault.lz_key, each.value.lz_key, var.client_config.landingzone_key)][try(each.value.keyvault.key, each.value.keyvault_key)].id
  
}