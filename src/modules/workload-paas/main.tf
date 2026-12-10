# SQL Database
resource "azurerm_mssql_server" "sql_server" {
  name                         = "${var.app_name}-db-server"
  resource_group_name          = var.rg_name
  location                     = var.location
  administrator_login          = "sqladmin"
  administrator_login_password = "TODO"
  version                      = "12.0"
}

resource "azurerm_mssql_database" "db" {
  name      = var.db_name
  server_id = azurerm_mssql_server.sql_server.id
  sku_name  = "S0"
}

# Web App (PaaS)
resource "azurerm_linux_web_app" "app" {
  name                = var.app_name
  resource_group_name = var.rg_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {
    always_on = true
  }
}

resource "azurerm_service_plan" "plan" {
  name                = "${var.app_name}-plan"
  resource_group_name = var.rg_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = "P1v2"
}

# Private Endpoint for SQL (Security)
resource "azurerm_private_endpoint" "sql_pe" {
  name                           = "${var.app_name}-sql-pe"
  location                       = var.location
  resource_group_name            = var.rg_name
  subnet_id                      = var.subnet_id
  private_connection_resource_id = var.private_connection_resource_id
  private_service_connection {
    name                 = "sql-privatelink"
    subresource_names    = ["sqlServer"]
    is_manual_connection = false
  }
}
