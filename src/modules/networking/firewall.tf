resource "azurerm_firewall_policy" "fw_policy" {
  name                = var.firewall_policy_name
  location            = var.location
  resource_group_name = var.hub_rg_name
  sku                 = "Basic"
}

resource "azurerm_firewall" "hub_fw" {
  name                = "${var.rg_prefix}-fw"
  location            = var.location
  resource_group_name = var.hub_rg_name
  sku_name            = "AZFW_Hub" #["AZFW_Hub" "AZFW_VNet"]
  sku_tier            = "Basic"
  #   gateway_ip_address = "10.0.1.4"


  firewall_policy_id = azurerm_firewall_policy.fw_policy.id



  #   ip_rule {
  #     name                    = "Allow-Internal"
  #     source_addresses        = [var.hub_vnet_address]
  #     destination_addresses   = [var.spoke_iaas_address, var.spoke_paas_address, var.spoke_micro_address]
  #     protocol                = "TCP"
  #     destination_ports      = ["80", "443"]
  #   }
}
