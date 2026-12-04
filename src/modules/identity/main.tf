# Primary Domain Controller
resource "azurerm_windows_virtual_machine" "dc_primary" {
  name                = "${var.vm_name_prefix}-01"
  resource_group_name = var.rg_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  network_interface_ids = [azurerm_network_interface.dc_primary.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer2022DatacenterEval"
    sku       = "WindowsServer2022DatacenterEval"
    version   = "preview"
  }
}

# Secondary Domain Controller (High Availability)
resource "azurerm_windows_virtual_machine" "dc_secondary" {
  name                = "${var.vm_name_prefix}-02"
  resource_group_name = var.rg_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  network_interface_ids = [azurerm_network_interface.dc_secondary.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer2022DatacenterEval"
    sku       = "WindowsServer2022DatacenterEval"
    version   = "preview"
  }
}

# Network Interfaces for both DCs
resource "azurerm_network_interface" "dc_primary" {
  name                = "${var.vm_name_prefix}-01-nic"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                    = var.hub_vnet_id # Note: You'd actually pass a specific Subnet ID here
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface" "dc_secondary" {
  name                = "${var.vm_name_prefix}-02-nic"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                    = var.hub_vnet_id
    private_ip_address_allocation = "Dynamic"
  }
}
