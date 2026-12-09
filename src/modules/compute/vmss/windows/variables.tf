# Required variables for the VMSS module.
# variable "os_type" {
#   description = "Operating system for the VMSS"
#   type        = string

#   validation {
#     condition     = contains(["windows", "linux"], lower(var.os_type))
#     error_message = "os_type must be either 'windows' or 'linux'."
#   }
# }

variable "name" {
  description = "The name of the Virtual Machine Scale Set and its NIC."
  type        = string
}

variable "rg_name" {
  description = "The name of the Resource Group containing the VMSS."
  type        = string
}

variable "location" {
  description = "The Azure region where the VMSS will be deployed."
  type        = string
}

variable "sku" {
  description = "The SKU (size) for the VMSS."
  type        = string
}

variable "extension_operations_enabled" {
  description = "Whether to enable operations for VMSS extensions."
  type        = bool
  default     = true
}

variable "vtpm_enabled" {
  description = "Whether to enable Virtual TPM for VMSS."
  type        = bool
  default     = false
}

variable "enable_automatic_updates" {
  description = "If automatic OS updates should be enabled."
  type        = bool
  default     = false
}

variable "encryption_at_host_enabled" {
  description = "Whether to enable encryption at the host level."
  type        = bool
  default     = false
}

variable "secure_boot_enabled" {
  description = "Whether to enforce secure boot on the VMSS."
  type        = bool
  default     = false
}

variable "provision_vm_agent" {
  description = "Whether to provision the VM agent."
  type        = bool
  default     = true
}

variable "identity_type" {
  description = "The type of identity to use (e.g., SystemAssigned, UserAssigned)."
  type        = string
  default     = "SystemAssigned"
}

variable "image_publisher" {
  description = "The publisher of the source image (e.g., 'MicrosoftWindowsServer')."
  type        = string
}

variable "image_offer" {
  description = "The offer of the source image (e.g., 'WindowsServer')."
  type        = string
}

variable "image_sku" {
  description = "The SKU of the source image (e.g., '2019-Datacenter')."
  type        = string
}

variable "storage_account_type" {
  description = "The storage...."
  type        = string
}

variable "image_version" {
  description = "The version of the source image (e.g., 'latest')."
  type        = string
  default     = "latest"
}

variable "upgrade_mode" {
  description = "The upgrade mode for the VMSS (e.g., Rolling, Manual, Automatic)."
  type        = string
  default     = "Rolling"

  validation {
    condition     = contains(["Manual", "Automatic", "Rolling"], var.upgrade_mode)
    error_message = "upgrade_mode must be Manual, Automatic, or Rolling."
  }
}

variable "enable_automatic_os_upgrade" {
  description = "If automatic OS upgrades should be enabled."
  type        = bool
  default     = false
}

variable "disable_automatic_rollback" {
  description = "If automatic rollback on OS upgrade should be disabled."
  type        = bool
  default     = false
}

variable "max_batch_instance_percent" {
  description = "Maximum percentage of instances to upgrade in a single batch."
  type        = number
  default     = 25
}

variable "max_unhealthy_instance_percent" {
  description = "Maximum percentage of unhealthy instances considered during upgrade."
  type        = number
  default     = 10
}

variable "max_unhealthy_upgraded_instance_percent" {
  description = "Maximum percentage of unhealthy instances after upgrade considered."
  type        = number
  default     = 10
}

variable "pause_time_between_batches" {
  description = "Time to pause between upgrade batches (in minutes, e.g., \"15\")."
  type        = string
  default     = "15"
}


variable "instances" {
  description = "The desired initial number of VMSS instances."
  type        = number
}

variable "admin_user_name" {
  description = "The administrative username for the VMSS instances."
  type        = string
}

variable "admin_user_password" {
  description = "The administrative password for the VMSS instances."
  type        = string
}

variable "platform_fault_domain_count" {
  description = "The count of fault domains for the VMSS."
  type        = number
}

variable "user_managed_identity_id" {
  description = "The ID of the user-assigned managed identity to use for the VMSS."
  type        = set(string)
}

variable "ip_config_subnet_id" {
  description = "The ID of the subnet where the VMSS NIC will be placed."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to all resources."
  type        = map(string)
  default     = {}
}

# Autoscale variables
variable "auto_scale_profile_name" {
  description = "The name of the Autoscale profile."
  type        = string
}

variable "email_notification_list" {
  description = "A list of email addresses to receive autoscale notifications."
  type        = list(string)
  default     = []
}

#### Extension Var section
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
  }
}

# Monitoring/Logging variables
variable "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace for monitoring extensions."
  type        = string
}

variable "log_analytics_workspace_key" {
  description = "The key for the Log Analytics Workspace for monitoring extensions."
  type        = string
  sensitive   = true
}

# Scripting/Security variables
variable "storage_acct_name" {
  description = "The name of the storage account used to host deployment scripts."
  type        = string
}

variable "storage_acct_key" {
  description = "The access key for the storage account."
  type        = string
  sensitive   = true
}

variable "active_directory_domain" {
  description = "The Active Directory domain name."
  type        = string
}

variable "ou_path" {
  description = "The Organizational Unit path (optional). If null or empty, domain join will attempt to join at the root."
  type        = string
  nullable    = true
}

variable "active_directory_username" {
  description = "The AD username used to join the domain."
  type        = string
}

variable "active_directory_password" {
  description = "The password for the AD username."
  type        = string
  sensitive   = true
}

# Key Vault variables
variable "vault_observed_certificate" {
  description = "The name of the certificate observed in the Key Vault."
  type        = list(string)
}