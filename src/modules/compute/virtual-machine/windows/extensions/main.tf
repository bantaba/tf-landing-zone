locals {
  extension_keys            = keys(var.extensions)
  vm_extension_combinations = setproduct(var.vm_names, local.extension_keys)
}

resource "azurerm_virtual_machine_extension" "this" {
  for_each = {
    for combination in local.vm_extension_combinations : "${combination[0]}-${combination[1]}" => {
      vm_name       = combination[0]
      extension_key = combination[1]
      extension_val = var.extensions[combination[1]]
    }
  }

  virtual_machine_id = azurerm_windows_virtual_machine.windows_vm[each.value.vm_name].id

  name                       = each.value.extension_key
  publisher                  = each.value.extension_val.publisher
  type                       = each.value.extension_val.type
  type_handler_version       = each.value.extension_val.type_handler_version
  auto_upgrade_minor_version = each.value.extension_val.auto_upgrade_minor_version
  automatic_upgrade_enabled  = each.value.extension_val.automatic_upgrade_enabled

  settings           = each.value.extension_val.settings
  protected_settings = each.value.extension_val.protected_settings

  dynamic "protected_settings_from_key_vault" {
    for_each = each.value.extension_val.protected_settings_from_key_vault != null ? [each.value.extension_val.protected_settings_from_key_vault] : []

    content {
      secret_url      = protected_settings_from_key_vault.value.secret_url
      source_vault_id = protected_settings_from_key_vault.value.source_vault_id
    }
  }
}
