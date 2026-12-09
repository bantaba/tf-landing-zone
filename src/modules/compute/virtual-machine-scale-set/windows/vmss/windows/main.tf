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
  # enable_automatic_updates     = var.enable_automatic_updates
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
    automatic_os_upgrade_enabled = var.enable_automatic_os_upgrade #false
    automatic_rollback_enabled  = var.disable_automatic_rollback  #false #Microsoft.Compute/EncryptionAtHost' feature is not enabled for this subscription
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
