variable "vm_names" {
  description = "A list of names for the Virtual Machines to which the extensions are applied."
  type        = list(string)
}

#################### EXT VAR Section
variable "extensions" {

  description = "VM extensions"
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

    AzurePolicy = { # For Azure Machine Configuration, Requires System Assigned Id
      publisher                  = "Microsoft.GuestConfiguration"
      type                       = "ConfigurationforWindows"
      type_handler_version       = "1.26.24"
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