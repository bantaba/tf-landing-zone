## Create Windows Base VM
# Main configuration file for the module.
#############################################################################
#region                  NIC creation
#############################################################################
# resource "azurerm_network_interface" "nic" {
#   for_each            = var.vm_names
#   name                = "${each.value}-nic"
#   location            = var.location
#   resource_group_name = var.rg_name

#   ip_configuration {
#     name                          = "internalNic"
#     subnet_id                     = var.subnet_id
#     private_ip_address_allocation = var.private_ip_address_allocation #"Dynamic"
#   }

#   tags = var.tags
# }
#endregion NIC
#######################


#region Create Mutlidisk VM
resource "azurerm_virtual_machine" "vm_multidisk" {
  location                         = var.location
  for_each                         = var.vm_names
  name                             = "${terraform.workspace}${each.value}"
  network_interface_ids            = [azurerm_network_interface.nic[each.key].id]
  resource_group_name              = var.rg_name
  vm_size                          = var.vm_size
  delete_os_disk_on_termination    = "${terraform.workspace}" != "prod" ? var.delete_os_disk_on_termination : false
  delete_data_disks_on_termination = "${terraform.workspace}" != "prod" ? var.delete_data_disks_on_termination : false

  storage_os_disk {
    create_option     = var.create_option
    caching           = var.os_disk_caching
    name              = "${each.value}_os_disk"
    managed_disk_type = terraform.workspace != "prod" ? var.managed_disk_type["standard"] : var.managed_disk_type["premium"]
    disk_size_gb      = 127
    os_type           = "Windows"
  }

  storage_image_reference {
    publisher = "microsoftsqlserver"
    offer     = "sql2022-ws2022"
    sku       = "enterprise-gen2"
    version   = "latest"
  }

  additional_capabilities {
    ultra_ssd_enabled = var.ultra_ssd_enabled
  }

  os_profile_windows_config {
    provision_vm_agent        = var.provision_vm_agent
    enable_automatic_upgrades = var.enable_automatic_upgrades
  }

  os_profile {
    admin_username = var.admin_username
    admin_password = var.admin_password
    computer_name  = each.value
  }

  identity {
    type         = "UserAssigned" #"SystemAssigned, UserAssigned"
    identity_ids = ["${var.user_managed_identity_id}"]
  }

  tags = var.tags

  dynamic "storage_data_disk" {
    for_each = []
    iterator = "value"
    labels   = ["value"]
    content {
      name                      = ""
      create_option             = ""
      lun                       = ""
      disk_size_gb              = ""
      managed_disk_type         = ""
      caching                   = ""
      write_accelerator_enabled = ""
    }
  }
  # SQL_DISK     LUN 0-63
  storage_data_disk { #DATA_DISK_H H:\
    name                      = "${each.value}_DATA_DISK_H"
    caching                   = var.data_disk_caching["RO"]
    create_option             = var.data_disk_create_option["empty"]
    managed_disk_type         = terraform.workspace != "prod" ? var.managed_disk_type["standard"] : var.managed_disk_type["premium"]
    disk_size_gb              = var.data_disk_size_gb["minimal"]
    lun                       = 5
    write_accelerator_enabled = var.write_accelerator_enabled
  }

  storage_data_disk { #TLOG_DISK O:\
    name                      = "${each.value}_SQL_TLOG_DISK"
    caching                   = var.data_disk_caching["RO"]
    create_option             = var.data_disk_create_option["empty"]
    managed_disk_type         = terraform.workspace != "prod" ? var.managed_disk_type["standard"] : var.managed_disk_type["premium"]
    disk_size_gb              = var.data_disk_size_gb["minimal"]
    lun                       = 10
    write_accelerator_enabled = var.write_accelerator_enabled
  }

  storage_data_disk { # TEMPDB_DISK T:\
    name                      = "${each.value}_SQL_TEMPDB_DISK"
    caching                   = var.data_disk_caching["RO"]
    create_option             = var.data_disk_create_option["empty"]
    managed_disk_type         = terraform.workspace != "prod" ? var.managed_disk_type["standard"] : var.managed_disk_type["premium"]
    disk_size_gb              = var.data_disk_size_gb["minimal"]
    lun                       = 15
    write_accelerator_enabled = var.write_accelerator_enabled
  }

  storage_data_disk { # BAK_DISK E:\
    name                      = "${each.value}_SQL_BAK_DISK"
    caching                   = var.data_disk_caching["RO"]
    create_option             = var.data_disk_create_option["empty"]
    managed_disk_type         = terraform.workspace != "prod" ? var.managed_disk_type["standard"] : var.managed_disk_type["premium"]
    disk_size_gb              = var.data_disk_size_gb["minimal"]
    lun                       = 20
    write_accelerator_enabled = var.write_accelerator_enabled
  }

  availability_set_id = var.availability_set_id
}

#endregion 

############################
#region                  Public IP & NIC creation
# resource "azurerm_public_ip" "main" {
#   name                = "${var.name}-ip"
#   location            = var.location
#   resource_group_name = var.rg_name
#   allocation_method   = "Static"
# }

# resource "azurerm_network_interface" "main" {
#   name                = "${var.name}-nic"
#   location            = var.location
#   resource_group_name = var.rg_name

#   ip_configuration {
#     private_ip_address_allocation = ""
#     # address_family       = "IPv4"
#     name                 = "internal"
#     public_ip_address_id = azurerm_public_ip.main.id
#     private_ip_address   = "10.0.0.X"                      # Assuming subnet DHCP assignment or placeholder IP
#     subnet_id            = var.network_interface_subnet_id # Requires a subnet ID variable
#   }
# }
#endregion 




#######################################

#region                  Creation of SQL Instance
resource "azurerm_mssql_virtual_machine" "sql_vm" {
  for_each              = var.virtual_machine_ids
  sql_license_type      = var.sql_license_type
  virtual_machine_id    = each.value
  r_services_enabled    = var.r_services_enabled
  sql_connectivity_port = var.sql_connectivity_port
  sql_connectivity_type = var.sql_connectivity_type

  sql_instance {
    max_dop                              = var.max_dop
    collation                            = var.collation
    min_server_memory_mb                 = var.min_server_memory_mb
    max_server_memory_mb                 = var.max_server_memory_mb
    adhoc_workloads_optimization_enabled = var.adhoc_workloads_optimization_enabled
    instant_file_initialization_enabled  = var.instant_file_initialization_enabled
    lock_pages_in_memory_enabled         = var.lock_pages_in_memory_enabled
  }

  assessment {
    enabled         = var.enable_assessment
    run_immediately = var.run_assessment

    schedule {
      monthly_occurrence = 1
      day_of_week        = "Wednesday"
      start_time         = "22:00"

    }
  }

  auto_patching {
    day_of_week                            = var.patch_day_of_week
    maintenance_window_duration_in_minutes = var.patch_duration
    maintenance_window_starting_hour       = var.patch_maint_window
  }

  storage_configuration {
    disk_type                      = var.storage_disk_type
    storage_workload_type          = var.storage_workload_type
    system_db_on_data_disk_enabled = true

    data_settings {
      default_file_path = "H:\\MSSQL\\DATA"
      luns              = var.data_lun
    }

    log_settings {
      default_file_path = "O:\\MSSQL\\DATA"
      luns              = var.log_lun
    }

    temp_db_settings {
      data_file_count        = var.data_file_count
      data_file_growth_in_mb = var.data_file_growth_in_mb
      data_file_size_mb      = var.data_file_size_mb
      default_file_path      = "T:\\MSSQL\\DATA"
      log_file_growth_mb     = var.log_file_growth_mb
      log_file_size_mb       = var.log_file_size_mb
      luns                   = var.tempdb_log_lun
    }
  }

  # key_vault_credential {
  #   key_vault_url = var.kvault_url
  #   name = var.kv_name
  #   service_principal_name = var.service_principal_name
  #   service_principal_secret = var.service_principal_secret
  # }

  auto_backup {
    retention_period_in_days        = var.retention_period_in_days
    system_databases_backup_enabled = true
    storage_account_access_key      = var.storage_account_access_key
    storage_blob_endpoint           = var.storage_blob_endpoint

    manual_schedule {
      full_backup_frequency           = var.full_backup_frequency
      full_backup_start_hour          = var.full_backup_start_hour
      full_backup_window_in_hours     = var.full_backup_window_in_hours
      log_backup_frequency_in_minutes = var.log_backup_frequency_in_minutes
    }
  }
}
#endregion
