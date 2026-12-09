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
  sku_name            = "AZFW_Hub" #Possible Values: ["AZFW_Hub" "AZFW_VNet"]
  sku_tier            = "Basic"    #Possible Values:  Premium, Standard, Basic
  #   gateway_ip_address = "10.0.1.4"


  firewall_policy_id = azurerm_firewall_policy.fw_policy.id

  # tags = var.tags
  ip_configuration {
    name                 = ""
    public_ip_address_id = ""
    subnet_id            = ""
  }
}
