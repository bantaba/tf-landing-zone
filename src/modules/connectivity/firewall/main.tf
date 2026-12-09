locals {
  total_collections = length(var.application_rule_collections) + length(var.network_rule_collections) + length(var.nat_rule_collections)
}

# Zone-redundant, Standard SKU, static public IP
resource "azurerm_public_ip" "this" {
  name                = "${var.name}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  zones               = var.sku_tier == "Basic" ? [] : var.availability_zones # Basic SKU: no zones
  tags                = var.tags
}

# Separate PIP for forced tunneling
resource "azurerm_public_ip" "mgmt" {
  count               = var.management_subnet_id == null ? 0 : 1
  name                = "${var.name}-pip-mgmt"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  zones               = var.sku_tier == "Basic" ? [] : var.availability_zones
  tags                = var.tags
}

# Firewall Policy — the modern way to manage rules; legacy azurerm_firewall
# rule blocks are deprecated and disabled on new subscriptions.
resource "azurerm_firewall_policy" "this" {
  name                = "${var.name}-policy"
  location            = var.location
  resource_group_name = var.resource_group_name
  #   sku_tier            = var.sku_tier # policy SKU must match firewall SKU

  # Basic doesn't support Deny — fail safe to Alert rather than break the plan
  threat_intelligence_mode = (var.sku_tier == "Basic" && var.threat_intelligence_mode == "Deny") ? "Alert" : var.threat_intelligence_mode

  # Never SNAT traffic to RFC1918 — keeps hub/spoke flows intact end-to-end
  private_ip_ranges = var.private_ip_ranges

  # Optional: inherit a parent policy for multi-hub consistency
  base_policy_id = var.base_policy_id

  dns {
    proxy_enabled = var.dns_proxy_enabled # lets the firewall resolve FQDN rules
    servers       = length(var.dns_servers) > 0 ? var.dns_servers : null
  }

  # Skip TI checks for known-good partners/suppliers
  dynamic "threat_intelligence_allowlist" {
    for_each = length(var.threat_intelligence_allowlist) > 0 ? [1] : []
    content {
      ip_addresses = var.threat_intelligence_allowlist
    }
  }

  # Premium-only: IDPS
  dynamic "intrusion_detection" {
    for_each = var.sku_tier == "Premium" ? [1] : []
    content {
      mode = var.idps_mode
    }
  }

  tags = var.tags
}

# The firewall itself
resource "azurerm_firewall" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = "AZFW_VNet" # AZFW_Hub is the Virtual WAN variant
  sku_tier            = var.sku_tier
  firewall_policy_id  = azurerm_firewall_policy.this.id
  zones               = var.sku_tier == "Basic" ? [] : var.availability_zones
  tags                = var.tags

  ip_configuration {
    name                 = "ipconfig1"
    subnet_id            = var.subnet_id
    public_ip_address_id = azurerm_public_ip.this.id
  }

  # Forced tunneling (Standard/Premium)
  dynamic "management_ip_configuration" {
    for_each = var.management_subnet_id == null ? [] : [1]
    content {
      name                 = "mgmtipconfig1"
      subnet_id            = var.management_subnet_id
      public_ip_address_id = azurerm_public_ip.mgmt[0].id
    }
  }
}

# Rule collections — group priority must be unique within the policy (100-65000)
resource "azurerm_firewall_policy_rule_collection_group" "this" {
  count              = local.total_collections > 0 ? 1 : 0
  name               = "rcg-${var.name}"
  firewall_policy_id = azurerm_firewall_policy.this.id
  priority           = var.rule_collection_group_priority

  # 1) DNAT (inbound publishing)
  dynamic "nat_rule_collection" {
    for_each = var.nat_rule_collections
    content {
      name     = nat_rule_collection.value.name
      priority = nat_rule_collection.value.priority
      action   = "Dnat"

      dynamic "rule" {
        for_each = nat_rule_collection.value.rules
        content {
          name                = rule.value.name
          protocols           = rule.value.protocols
          source_addresses    = rule.value.source_addresses
          destination_address = rule.value.destination_address
          destination_ports   = rule.value.destination_ports
          translated_address  = rule.value.translated_address
          translated_port     = rule.value.translated_port
        }
      }
    }
  }

  # 2) Network (L3/L4)
  dynamic "network_rule_collection" {
    for_each = var.network_rule_collections
    content {
      name     = network_rule_collection.value.name
      priority = network_rule_collection.value.priority
      action   = network_rule_collection.value.action

      dynamic "rule" {
        for_each = network_rule_collection.value.rules
        content {
          name                  = rule.value.name
          protocols             = rule.value.protocols
          source_addresses      = rule.value.source_addresses
          source_ip_groups      = rule.value.source_ip_groups
          destination_addresses = rule.value.destination_addresses
          destination_ip_groups = rule.value.destination_ip_groups
          destination_fqdns     = rule.value.destination_fqdns
          destination_ports     = rule.value.destination_ports
        }
      }
    }
  }

  # 3) Application (L7 FQDN/URL)
  dynamic "application_rule_collection" {
    for_each = var.application_rule_collections
    content {
      name     = application_rule_collection.value.name
      priority = application_rule_collection.value.priority
      action   = application_rule_collection.value.action

      dynamic "rule" {
        for_each = application_rule_collection.value.rules
        content {
          name                  = rule.value.name
          source_addresses      = rule.value.source_addresses
          source_ip_groups      = rule.value.source_ip_groups
          destination_fqdns     = rule.value.destination_fqdns
          destination_fqdn_tags = rule.value.destination_fqdn_tags
          web_categories        = rule.value.web_categories # Premium only

          dynamic "protocols" {
            for_each = rule.value.protocols
            content {
              type = protocols.value.type
              port = protocols.value.port
            }
          }
        }
      }
    }
  }
}

# Resource-specific log tables (AZFW*) via Dedicated destination type
resource "azurerm_monitor_diagnostic_setting" "this" {
  count                          = var.log_analytics_workspace_id == null ? 0 : 1
  name                           = "diag-${var.name}"
  target_resource_id             = azurerm_firewall.this.id
  log_analytics_workspace_id     = var.log_analytics_workspace_id
  log_analytics_destination_type = var.log_analytics_destination_type

  dynamic "enabled_log" {
    for_each = var.log_categories
    content {
      category = enabled_log.value
    }
  }

  dynamic "metric" {
    for_each = var.metric_categories
    content {
      category = metric.value
    }
  }
}