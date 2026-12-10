
resource "azurerm_linux_virtual_machine" "main" {
  name                  = var.name
  location              = var.location
  resource_group_name   = var.rg_name
  network_interface_ids = [azurerm_network_interface.main.id]
  admin_username        = var.admin_username
  admin_password        = var.admin_password
  computer_name         = var.name
  size                  = var.vm_size

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.storage_account_type
  }

  source_image_reference {
    publisher = ""
    offer     = ""
    sku       = ""
    version   = ""
  }
}