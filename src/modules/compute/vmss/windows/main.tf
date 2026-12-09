resource "azurerm_windows_virtual_machine_scale_set" "vmss" {
  name                         = var.name
  resource_group_name          = var.rg_name
  location                     = var.location
  sku                          = var.sku
  upgrade_mode                 = var.upgrade_mode
  instances                    = var.instances
  admin_username               = var.admin_user_name
  admin_password               = var.admin_user_password
  extension_operations_enabled = var.extension_operations_enabled
  platform_fault_domain_count  = var.platform_fault_domain_count
  provision_vm_agent           = var.provision_vm_agent
  vtpm_enabled                 = var.vtpm_enabled
  enable_automatic_updates     = var.enable_automatic_updates
  encryption_at_host_enabled   = var.encryption_at_host_enabled
  secure_boot_enabled          = var.secure_boot_enabled

  # automatic_instance_repair {
  #   enabled = false
  #   grace_period = "30"
  # } #"Automatic repairs not supported for this Virtual Machine Scale Set because a health probe or health extension was not provided."

  #TODO: To be implemented in a future iteration
  # rolling_upgrade_policy {  # rolling_upgrade_policy` block must be specified when `upgrade_mode` is set to "Rolling
  #   cross_zone_upgrades_enabled = 
  #   max_batch_instance_percent = 
  #   max_unhealthy_instance_percent = 
  #   max_unhealthy_upgraded_instance_percent = 
  #   pause_time_between_batches = 
  #   prioritize_unhealthy_instances_enabled = 
  # } # rolling_upgrade_policy` block must be specified when `upgrade_mode` is set to "Rolling

  dynamic "rolling_upgrade_policy" {
    for_each = var.upgrade_mode == "Rolling" ? [1] : []

    content {
      max_batch_instance_percent              = var.max_batch_instance_percent
      max_unhealthy_instance_percent          = var.max_unhealthy_instance_percent
      max_unhealthy_upgraded_instance_percent = var.max_unhealthy_upgraded_instance_percent
      pause_time_between_batches              = var.pause_time_between_batches
    }
  }

  automatic_os_upgrade_policy {                                   #Automatic OS Upgrade is not supported for this Virtual Machine Scale Set because a health probe or health extension was not specified."
    enable_automatic_os_upgrade = var.enable_automatic_os_upgrade #false
    disable_automatic_rollback  = var.disable_automatic_rollback  #false #Microsoft.Compute/EncryptionAtHost' feature is not enabled for this subscription
  }


  identity {
    type         = var.identity_type
    identity_ids = var.user_managed_identity_id
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = var.image_version
  }

  os_disk {
    storage_account_type = var.storage_account_type #"Standard_LRS"
    caching              = "ReadWrite"
  }

  network_interface {
    name    = "${var.name}nic"
    primary = true

    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = var.ip_config_subnet_id
    }
  }

  tags = var.tags
}


resource "azurerm_monitor_autoscale_setting" "auto_scale" {
  name                = "${azurerm_windows_virtual_machine_scale_set.vmss.name}myAutoscaleSetting"
  resource_group_name = azurerm_windows_virtual_machine_scale_set.vmss.resource_group_name
  location            = azurerm_windows_virtual_machine_scale_set.vmss.location
  target_resource_id  = azurerm_windows_virtual_machine_scale_set.vmss.id

  profile {
    name = var.auto_scale_profile_name

    capacity {
      default = 2  #auto_scale_default
      minimum = 2  #auto_scale_min
      maximum = 10 #auto_scale_max
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_windows_virtual_machine_scale_set.vmss.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        time_aggregation   = "Average"
        operator           = "GreaterThan"
        threshold          = 75
        metric_namespace   = "microsoft.compute/virtualmachinescalesets"
        dimensions {
          name     = "AppName"
          operator = "Equals"
          values   = ["App1"]
        }
      }

      scale_action {
        direction = "Increase"
        type      = "ChangeCount"
        value     = "1" #scale_in_interval
        cooldown  = "PT1M"
      }
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_windows_virtual_machine_scale_set.vmss.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        time_aggregation   = "Average"
        operator           = "LessThan"
        threshold          = 25
      }

      scale_action {
        direction = "Decrease"
        type      = "ChangeCount"
        value     = "1" #scale_out_interval
        cooldown  = "PT1M"
      }
    }
  }

  notification {
    email {
      send_to_subscription_administrator    = false
      send_to_subscription_co_administrator = false
      custom_emails                         = var.email_notification_list
    }
  }

  depends_on = [
    azurerm_windows_virtual_machine_scale_set.vmss
  ]
}


############################################################################
#  END vmss

#region vmss ext

resource "azurerm_virtual_machine_scale_set_extension" "this" {
  virtual_machine_scale_set_id = azurerm_windows_virtual_machine_scale_set.vmss.id
  for_each                     = var.extensions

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


###
/* TODO: later


endregion vmss ext





############################################################################
                  VM autoshutdown
############################################################################
resource "azurerm_dev_test_global_vm_shutdown_schedule" "autoShutdown" {
  virtual_machine_id = azurerm_windows_virtual_machine_scale_set.vmss.id
  location           = azurerm_windows_virtual_machine_scale_set.vmss.location
  enabled            = true

  daily_recurrence_time = "1800"
  timezone              = "Pacific Standard Time"

  notification_settings {
    enabled = false
    # time_in_minutes = "60"
    # webhook_url     = "https://sample-webhook-url.example.com"
  }
}
*/
#############################################################################
#   END autoShutdown
