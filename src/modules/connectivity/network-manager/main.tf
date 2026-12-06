
resource "azurerm_network_manager" "netmgr" {
  name                = var.network_manager_name
  resource_group_name = var.resource_group_name
  location            = var.location
  scope {
    subscription_ids = var.subscription_ids # [data.azurerm_subscription.current.id]
  }

  scope_accesses = ["Connectivity", "SecurityAdmin"]

  tags = var.tags
}

resource "azurerm_network_manager_network_group" "netmgr_ng" {
  depends_on         = [azurerm_network_manager.netmgr]
  name               = var.network_manager_network_group_name
  network_manager_id = azurerm_network_manager.netmgr.id
}


resource "azurerm_network_manager_connectivity_configuration" "netmgr_cc" {
  depends_on            = [azurerm_network_manager.netmgr, azurerm_network_manager_network_group.netmgr_ng]
  name                  = var.network_manager_conn_config_name
  network_manager_id    = azurerm_network_manager.netmgr.id
  connectivity_topology = var.connectivity_topology
  applies_to_group {
    group_connectivity = var.group_connectivity
    network_group_id   = azurerm_network_manager_network_group.netmgr_ng.id
  }

  hub {
    resource_id   = var.resource_id
    resource_type = "Microsoft.Network/virtualNetworks"
  }
}