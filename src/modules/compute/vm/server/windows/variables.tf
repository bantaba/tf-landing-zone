# Variables required for the single Virtual Machine module.

variable "name" {
  description = "The name of the Virtual Machine."
  type        = string
  default     = null # Assuming this variable might be used for naming conventions outside of the module
}

variable "rg_name" {
  description = "The name of the Resource Group containing the VM."
  type        = string
}

variable "location" {
  description = "The Azure region where the VM will be deployed."
  type        = string
}

variable "vm_names" {
  description = "A list of names for the Virtual Machines to create (one per VM instance)."
  type        = list(string)
}

variable "vm_size" {
  description = "The size (SKU) of the VM (e.g., Standard_D2s_v3)."
  type        = string
}

variable "admin_username" {
  description = "The administrative username for the VM."
  type        = string
}

variable "admin_password" {
  description = "The administrative password for the VM."
  type        = string
  sensitive   = true
}

variable "network_interface_ids" {
  description = "A list of Network Interface Card (NIC) IDs to associate with the VM(s)."
  type        = list(string)
}

variable "subnet_id" {
  description = "The ID of the subnet where the NIC will be placed."
  type        = string
}

variable "private_ip_address_allocation" {
  description = "The private IP address allocation strategy (e.g., 'Dynamic' or 'Static')."
  type        = string
  default     = "Dynamic"
}

variable "tags" {
  description = "A map of tags to assign to all resources."
  type        = map(string)
  default     = {}
}

# --- VM Identity Variables ---

variable "identity_type" {
  description = "The identity type for the VM ('SystemAssigned' or 'UserAssigned')."
  type        = string
  default     = []

  validation {
    condition     = contains(["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"], var.identity_type)
    error_message = "identity_type must be SystemAssigned, UserAssigned, or SystemAssigned, UserAssigned. "
  }
}

variable "user_assigned_identity_ids" {
  description = "Optional list of IDs for User Assigned Managed Identities."
  type        = list(string)
  default     = []
}

# --- OS Disk & Image Source Variables ---

variable "storage_account_type" {
  description = "The storage account type for the OS Disk (e.g., Standard_LRS)."
  type        = string
  default     = "Standard_LRS"
}

variable "image_publisher" {
  description = "The publisher of the source OS image (e.g., 'MicrosoftWindowsServer')."
  type        = string
}

variable "image_offer" {
  description = "The offer of the source OS image (e.g., 'WindowsServer')."
  type        = string
}

variable "image_sku" {
  description = "The SKU of the source OS image (e.g., '2022-datacenter-azure-edition-hotpatch')."
  type        = string
}

variable "image_version" {
  description = "The version of the source OS image (e.g., 'latest')."
  type        = string
}

# --- Advanced VM Configuration Variables ---

variable "ultra_ssd_enabled" {
  description = "Enables Ultra SSD capability for the VM."
  type        = bool
  default     = false
}

variable "availability_set_id" {
  description = "Optional ID of the Availability Set for the VM."
  type        = optional(string)
  default     = null
}

variable "vtpm_enabled" {
  description = "Enables Virtual TPM capability for the VM."
  type        = bool
  default     = false
}

variable "patch_mode" {
  description = "Sets the patch mode for the VM (e.g., 'Manual' or 'Automatic')."
  type        = string
  default     = "Manual"
}

variable "automatic_updates_enabled" {
  description = "Controls if automatic OS updates are enabled for the VM."
  type        = bool
  default     = false
}

variable "hotpatching_enabled" {
  description = "Controls if hotpatching is enabled for the VM."
  type        = bool
  default     = false
}

variable "allow_extension_operations" {
  description = "Allows extension operations on the VM."
  type        = bool
  default     = false
}

variable "encryption_at_host_enabled" {
  description = "Enables encryption at the host level for the VM."
  type        = bool
  default     = false
}

variable "provision_vm_agent" {
  description = "Determines if the VM agent should be provisioned."
  type        = bool
  default     = true
}

variable "storage_account_uri" {
  description = "The URI for the storage account used for boot diagnostics."
  type        = string
  default     = null
}

variable "secure_boot_enabled" {
  description = "Enables Secure Boot for the VM."
  type        = bool
  default     = false
}

variable "dsc_server_endpoint" {
  type        = string
  description = "The endpoint of the DSC server"
}

variable "dsc_config" {
  description = "The DSC Node Configuration name"
  type        = string
}

variable "dsc_mode" {
  description = "Specifies how the LCM actually applies the configuration to the target nodes. Possible values are ApplyOnly, ApplyAndMonitor, and ApplyAndAutoCorrect."
  type        = string
  default     = "ApplyAndMonitor"
}
variable "dsc_primary_access_key" {
  description = "The DSC Primary/Secondary access key"
  type        = string
  sensitive   = true
}

#################### EXT VAR Section
variable "extensions" {
  description = "VMSS extensions"
  type = map(object({
    publisher                  = string
    type                       = string
    type_handler_version       = string
    auto_upgrade_minor_version = bool
    automatic_upgrade_enabled  = bool
    settings                   = optional(string)
    protected_settings         = optional(string)
    protected_settings_from_key_vault = optional(object({
      secret_url      = string
      source_vault_id = string
    }))
  }))

  default = {
    BGInfo = {
      publisher                  = "Microsoft.Compute"
      type                       = "BGInfo"
      type_handler_version       = "2.1"
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = true
    }

    GuestHealthWindowsAgent = {
      publisher                  = "Microsoft.Azure.Monitor.VirtualMachines.GuestHealth"
      type                       = "GuestHealthWindowsAgent"
      type_handler_version       = "1.0"
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = false
    }

    AzureMonitorWindowsAgent = {
      publisher                  = "Microsoft.Azure.Monitor"
      type                       = "AzureMonitorWindowsAgent"
      type_handler_version       = "1.0"
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = true
    }

    AzurePolicy = {
      publisher                  = "Microsoft.GuestConfiguration"
      type                       = "ConfigurationforWindows"
      type_handler_version       = "1.0"
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = true
    }

    GenevaMonitoring = {
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = true
      publisher                  = "Microsoft.Azure.Geneva"
      type                       = "GenevaMonitoring"
      type_handler_version       = "2.5"
    }

    DependencyAgentWindows = {
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = true
      publisher                  = "Microsoft.Azure.Monitoring.DependencyAgent"
      type                       = "DependencyAgentWindows"
      type_handler_version       = "9.6"
      settings = jsonencode({
        "workspaceId" : var.log_analytics_workspace_id
      })

      protected_settings = jsonencode({
        "workspaceKey" : var.log_analytics_workspace_key
      })
    }

    IaaSAntimalware = {

      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = false
      publisher                  = "Microsoft.Azure.Security"
      type                       = "IaaSAntimalware"
      type_handler_version       = "1.3"

      settings = jsonencode({
        "AntimalwareEnabled" : true,
        "RealtimeProtectionEnabled" : true,
        "ScheduledScanSettings" : {
          "isEnabled" : true,
          "day" : "7",
          "time" : "120",
          "scanType" : "Quick"
        },
        "Exclusions" : {
          "extensions" : "",
          "Paths" : "",
          "Processes" : ""
        }
      })
      protected_settings = jsonencode({})
    }

    KeyVaultForWindows = {
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = true
      publisher                  = "Microsoft.azure.keyvault"
      type                       = "KeyVaultForWindows"
      type_handler_version       = "1.0"

      settings = jsonencode({
        "secretsManagementSettings" : {
          "pollingIntervalInS" : "3600",
          "certificateStoreName" : "MY",
          "linkOnRenewal" : true,
          "certificateStoreLocation" : "LocalMachine",
          "requireInitialSync" : true,
          "observedCertificates" : var.vault_observed_certificate
        }
      })

      protected_settings = jsonencode({})
    }

    JsonADDomainExtension = {
      publisher            = "Microsoft.Compute"
      type                 = "JsonADDomainExtension"
      type_handler_version = "1.3"

      settings = jsonencode({
        "Name" : var.active_directory_domain,
        "OUPath" : var.ou_path != null ? var.ou_path : "",
        "User" : "${var.active_directory_username}@${var.active_directory_domain}",
        "Restart" : "true",
        "Options" : "3"
      })

      protected_settings_from_key_vault = {
        secret_url      = var.kv_secret_url
        source_vault_id = var.kv_source_vault_id
      }

      # protected_settings = jsonencode({  "Password": var.active_directory_password })
    }

    NetworkWatcher = {
      auto_upgrade_minor_version = true
      automatic_upgrade_enabled  = true
      publisher                  = "Microsoft.Azure.NetworkWatcher"
      type                       = "NetworkWatcherAgentWindows"
      type_handler_version       = "1.4"

      settings           = jsonencode({})
      protected_settings = jsonencode({})
    }

    CustomScriptExtension = { # Can trigger alerts from alers due to potential security risk, look into other implementation

      publisher                  = "Microsoft.Compute"
      auto_upgrade_minor_version = true
      type                       = "CustomScriptExtension"
      type_handler_version       = "1.10"

      settings = jsonencode({})

      protected_settings = jsonencode({
        "commandToExecute" : "powershell -ExecutionPolicy Bypass -Scope Process  -file DeployAzSecPack.ps1",
        "storageAccountName" : var.storage_acct_name,
        "storageAccountKey" : var.storage_acct_key,
        "fileUris" : [
          "https://${var.storage_acct_name}.blob.core.windows.net/test-scripts/DeployAzSecPack.ps1"
        ]
      })
    }

    DSC = { # Move to  Azure Machine Configuration 
      publisher            = "Microsoft.Powershell"
      type                 = "DSC"
      type_handler_version = "2.83"

      settings = jsonencode({
        "configurationArguments" : {
          "RegistrationUrl" : var.dsc_server_endpoint,
          "NodeConfigurationName" : var.dsc_config.localhost,
          "ConfigurationMode" : var.dsc_mode,
          "ConfigurationModeFrequencyMins" : 15,
          "RefreshFrequencyMins" : 30,
          "RebootNodeIfNeeded" : true,
          "ActionAfterReboot" : "continueConfiguration",
          "AllowModuleOverwrite" : true
        }
      })

      protected_settings = jsonencode({
        "configurationArguments" : {
          "RegistrationKey" : {
            "UserName" : "PLACEHOLDER_DONOTUSE",
            "Password" : var.dsc_primary_access_key
          }
        }
      })
    }
  }
}
