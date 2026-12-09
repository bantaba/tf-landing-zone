
# VM Ext 
resource "azurerm_virtual_machine_extension" "this" {
  virtual_machine_id = [azurerm_windows_virtual_machine.windows_vm[each.key].id]
  for_each           = var.extensions

  name                       = each.key
  publisher                  = each.value.publisher
  type                       = each.value.type
  type_handler_version       = each.value.type_handler_version
  auto_upgrade_minor_version = each.value.auto_upgrade_minor_version
  automatic_upgrade_enabled  = each.value.automatic_upgrade_enabled

  settings           = ach.value.settings
  protected_settings = each.value.protected_settings

  dynamic "protected_settings_from_key_vault" {
    for_each = each.value.protected_settings_from_key_vault != null ? [each.value.protected_settings_from_key_vault] : []

    content {
      secret_url      = protected_settings_from_key_vault.value.secret_url
      source_vault_id = protected_settings_from_key_vault.value.source_vault_id
    }
  }
}