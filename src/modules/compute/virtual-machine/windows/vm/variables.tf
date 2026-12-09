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
