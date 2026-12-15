#############################################################################
#region                   NIC creation
#############################################################################
resource "azurerm_network_interface" "nic" {
  for_each            = var.vm_names
  name                = "${each.value}-nic"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internalNic"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = var.private_ip_address_allocation #"Dynamic"
  }

  tags = var.tags

}
#endregion NIC creation


#############################################################################
#region                   VM creation
#############################################################################
resource "azurerm_windows_virtual_machine" "windows_vm" {
  location = var.location
  size     = var.vm_size

  for_each              = var.vm_names
  name                  = each.value
  resource_group_name   = var.rg_name
  admin_username        = var.admin_username
  admin_password        = var.admin_password
  network_interface_ids = azurerm_network_interface.nic[each.key].id
  identity {
    type         = var.identity_type #"UserAssigned" #"SystemAssigned, UserAssigned"
    identity_ids = var.user_assigned_identity_ids

  }

  lifecycle {
    precondition {
      condition = (
        !contains(
          ["UserAssigned", "SystemAssigned, UserAssigned"],
          var.identity_type
        )
        || length(var.user_assigned_identity_ids) > 0
      )
      error_message = "user_assigned_identity_ids must be provided when identity_type includes UserAssigned."
    }
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.storage_account_type
  }

  source_image_reference {
    publisher = var.image_publisher #MicrosoftWindowsServer
    offer     = var.image_offer     #WindowsServer
    sku       = var.image_sku       # 2022-datacenter-azure-edition-hotpatch
    version   = var.image_version   #"latest"
  }


  additional_capabilities {
    ultra_ssd_enabled = var.ultra_ssd_enabled
  }

  availability_set_id = var.availability_set_id != null ? var.availability_set_id : null

  vtpm_enabled               = var.vtpm_enabled
  patch_mode                 = var.patch_mode
  patch_assessment_mode      = var.patch_mode
  # automatic_updates_enabled  = var.automatic_updates_enabled
  hotpatching_enabled        = var.hotpatching_enabled
  allow_extension_operations = var.allow_extension_operations #true
  encryption_at_host_enabled = var.encryption_at_host_enabled
  provision_vm_agent         = var.provision_vm_agent
  tags                       = var.tags
  secure_boot_enabled        = var.secure_boot_enabled #true

  boot_diagnostics {
    storage_account_uri = var.storage_account_uri
  }
}
