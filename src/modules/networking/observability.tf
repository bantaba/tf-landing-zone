# --- NSG Flow Logs ---
# Note: This creates the flow logs for the IaaS spoke NSG
resource "azurerm_diagnostic_setting" "nsg_flow_logs" {
  name               = "nsg-flow-logs"
  enabled_log       = ["FlowLog"]
  storage_account_id = var.storage_account_id # You'll need to pass a storage account ID for logs
  metric_namespace   = "NETWORK_SECURITY_GROUPS"
  
  # This links the NSG to the Log Analytics Workspace
  # (In a real prod env, you'd iterate through all NSGs)
  resource_id        = azurerm_network_security_group.spoke_iaas_nsg.id
}

# --- Firewall Logs ---
# Sends all Firewall logs to your Platform Log Analytics Workspace
resource "azurerm_diagnostic_setting" "firewall_logs" {
  name               = "firewall-logs"
  enabled_log       = ["AzureFirewallLogs", "ApplicationRuleLog", "NetworkRuleLog"]
  metric_namespace   = "AZURE_FIREWALL"
  
  # Link to your Platform Log Analytics Workspace
  log_analytics_workspace_id = var.log_analytics_workspace_id
  
  resource_id       = azurerm_firewall.hub_fw.id
}
