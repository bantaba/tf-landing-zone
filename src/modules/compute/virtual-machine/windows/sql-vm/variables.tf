#region NIC Creation
variable "private_ip_address_allocation" {
  description = "The private IP address allocation method (e.g., Dynamic, Static)."
  type        = string
  default     = "Dynamic"
}

variable "network_interface_subnet_id" {
  description = "The ID of the subnet for the public-facing NIC."
  type        = string
}
#endregion

variable "sql_license_type" {
  type        = string
  default     = "PAYG"
  description = "The SQL Server license type. Possible values are AHUB (Azure Hybrid Benefit), DR (Disaster Recovery), and PAYG (Pay-As-You-Go). "
}

variable "virtual_machine_ids" {
  type        = set(string)
  description = "The ID(s) of the Virtual Machine."
}

variable "r_services_enabled" {
  type        = bool
  default     = true
  description = "Should R Services be enabled?"
}

variable "sql_connectivity_port" {
  type        = number
  default     = 1433
  description = "The SQL Server port. Defaults to 1433."
}

variable "sql_connectivity_type" {
  type        = string
  default     = "PRIVATE"
  description = "The connectivity type used for this SQL Server. Possible values are LOCAL, PRIVATE and PUBLIC. Defaults to PRIVATE."
}

variable "max_dop" {
  type        = number
  default     = 0
  description = "Maximum Degree of Parallelism of the SQL Server. Possible values are between 0 and 32767. Defaults to 0."
}

variable "collation" {
  type        = string
  default     = "SQL_Latin1_General_CP1_CI_AS"
  description = "Collation of the SQL Server. Defaults to SQL_Latin1_General_CP1_CI_AS."
}

variable "min_server_memory_mb" {
  type        = number
  default     = 0
  description = "Minimum amount memory that SQL Server Memory Manager can allocate to the SQL Server process. Possible values are between 0 and 2147483647 Defaults to 0."
}

variable "max_server_memory_mb" { # TODO validate: max_server_memory_mb must be greater than or equal to min_server_memory_mb
  type        = number
  default     = 2147483647
  description = "Maximum amount memory that SQL Server Memory Manager can allocate to the SQL Server process. Possible values are between 128 and 2147483647 Defaults to 2147483647."
}

variable "adhoc_workloads_optimization_enabled" {
  type        = bool
  default     = false
  description = "Specifies if the SQL Server is optimized for adhoc workloads. Possible values are true and false. Defaults to false."
}

variable "instant_file_initialization_enabled" {
  type        = bool
  default     = false
  description = "Specifies if Instant File Initialization is enabled for the SQL Server. Possible values are true and false. Defaults to false."
}

variable "enable_assessment" {
  type        = bool
  default     = true
  description = "Should Assessment be enabled? Defaults to true."
}

variable "lock_pages_in_memory_enabled" {
  type        = bool
  default     = false
  description = ") Specifies if Lock Pages in Memory is enabled for the SQL Server. Possible values are true and false. Defaults to false."
}

variable "run_assessment" {
  type        = bool
  default     = true
  description = "Should Assessment be run immediately? Defaults to false."
}

variable "patch_maint_window" {
  type        = number
  default     = 2
  description = "The Hour, in the Virtual Machine Time-Zone when the patching maintenance window should begin."
}

variable "patch_day_of_week" {
  type        = string
  default     = "Monday"
  description = "The day of week to apply the patch on. Possible values are Monday, Tuesday, Wednesday, Thursday, Friday, Saturday and Sunday."
}

variable "patch_duration" {
  type        = number
  default     = 90
  description = "The size of the Maintenance Window in minutes."
}

variable "data_lun" {
  type        = list(number)
  nullable    = false
  description = "The Logical Unit Numbers for the disk(s) to be assigned to the SQL data disk."
}

variable "log_lun" {
  type        = list(number)
  nullable    = false
  description = "The Logical Unit Numbers for the disk(s) to be assigned to the SQL log data disk."
}

variable "tempdb_log_lun" {
  type        = list(number)
  nullable    = false
  description = "The Logical Unit Numbers for the disk(s) to be assigned to the SQL tempdb data disk."
}

variable "storage_disk_type" {
  type        = string
  default     = "NEW"
  description = "The type of disk configuration to apply to the SQL Server. Valid values include NEW, EXTEND, or ADD."
}

variable "data_file_count" {
  type        = number
  default     = 8
  description = "The SQL Server default file count. This value defaults to 8"
}

variable "storage_workload_type" {
  type        = string
  default     = "OLTP"
  description = "The type of storage workload. Valid values include GENERAL, OLTP, or DW."
}

variable "data_file_growth_in_mb" {
  type        = number
  default     = 512
  description = "The SQL Server default file size - This value defaults to 512"
}
variable "data_file_size_mb" {
  type        = number
  default     = 256
  description = "The SQL Server default file size - This value defaults to 256"
}

variable "log_file_growth_mb" {
  type        = number
  default     = 512
  description = "The SQL Server default file size - This value defaults to 512"
}

variable "log_file_size_mb" {
  type        = number
  default     = 256
  description = "The SQL Server default file size - This value defaults to 256"
}

# variable "encryption_password" {
#     type = string
#     sensitive = true
#     nullable = true
#     description = "Encryption password to use. Must be specified when encryption is enabled."
# }

# variable "encryption_enabled" {
#   type        = bool
#   default     = false
#   description = " Enable or disable encryption for backups. Defaults to false."
# }

variable "retention_period_in_days" {
  type        = number
  default     = 30
  description = " Retention period of backups, in days. Valid values are from 1 to 30."
}

variable "storage_account_access_key" {
  type        = string
  description = "Access key for the storage account where backups will be kept."
}

variable "storage_blob_endpoint" {
  type        = string
  description = "Blob endpoint for the storage account where backups will be kept."
}

variable "full_backup_frequency" {
  type        = string
  default     = "Daily"
  description = "Frequency of full backups. Valid values include Daily or Weekly."
}
variable "full_backup_start_hour" {
  type        = number
  default     = 20
  description = "Start hour of a given day during which full backups can take place. Valid values are from 0 to 23."
}
variable "full_backup_window_in_hours" {
  type        = number
  default     = 2
  description = "Duration of the time window of a given day during which full backups can take place, in hours. Valid values are between 1 and 23."
}
variable "log_backup_frequency_in_minutes" {
  type        = number
  default     = 60
  description = "Frequency of log backups, in minutes. Valid values are from 5 to 60."
}

#region azure vm creation vars
variable "vm_names" {
  type        = set(string)
  description = "Specifies the name(s) of the Virtual Machine."
}

variable "subnet_id" {
  type        = string
  description = "(optional) describe your variable"
}

variable "location" {
  type        = string
  description = "Specifies the Azure Region where the Virtual Machine exists."
}

variable "rg_name" {
  type        = string
  description = "pecifies the name of the Resource Group in which the Virtual Machine should exist."
}

variable "vm_size" {
  type        = string
  default     = "Standard_DS2_v2"
  description = "pecifies the size of the Virtual Machine. Reference https://learn.microsoft.com/en-us/azure/virtual-machines/sizes-general"
}

variable "delete_data_disks_on_termination" {
  type        = bool
  default     = true
  description = "Should the Data Disks (either the Managed Disks / VHD Blobs) be deleted when the Virtual Machine is destroyed? Defaults to false."
}

variable "delete_os_disk_on_termination" {
  type        = bool
  default     = true
  description = "Should the OS Disk (either the Managed Disk / VHD Blob) be deleted when the Virtual Machine is destroyed? Defaults to false."
}

variable "ultra_ssd_enabled" {
  type        = bool
  default     = false
  description = " Should Ultra SSD disk be enabled for this Virtual Machine?"
}

variable "create_option" {
  type        = string
  default     = "FromImage"
  description = "Specifies how the OS Disk should be created. Possible values are Attach (managed disks only) and FromImage"
}

variable "os_disk_caching" {
  type        = string
  default     = "ReadWrite"
  description = "Specifies the caching requirements for the OS Disk. Possible values include None, ReadOnly and ReadWrite."
}

variable "provision_vm_agent" {
  type        = bool
  default     = true
  description = "Should the Azure Virtual Machine Guest Agent be installed on this Virtual Machine? Defaults to false."
}

variable "enable_automatic_upgrades" {
  type        = bool
  default     = true
  description = "Are automatic updates enabled on this Virtual Machine? Defaults to false."
}

variable "admin_username" {
  type        = string
  description = "Specifies the name of the local administrator account."
}

variable "admin_password" {
  type        = string
  description = "The password associated with the local administrator account."
}

variable "write_accelerator_enabled" {
  type        = bool
  default     = false
  description = "Specifies if Write Accelerator is enabled on the disk. This can only be enabled on Premium_LRS managed disks with no caching and M-Series VMs. Defaults to false."
}

variable "data_disk_caching" {
  type        = map(string)
  description = "Specifies the caching requirements for the Data Disk. Possible values include None, ReadOnly and ReadWrite."
  default = {
    none = "None"
    RO   = "ReadOnly"
    RW   = "ReadWrite"
  }
}

variable "data_disk_create_option" {
  type        = map(string)
  description = "Specifies the caching requirements for the Data Disk. Possible values include None, ReadOnly and ReadWrite."
  default = {
    empty      = "Empty"
    attach     = "Attach"
    from_image = "FromImage"
  }
}

# variable "" {
#     type = string
#     default = "Standard_LRS"
#     description = "Specifies the type of managed disk to create. Possible values are either Standard_LRS, StandardSSD_LRS, Premium_LRS or UltraSSD_LRS."
# }

variable "managed_disk_type" {
  type        = map(string)
  description = "Specifies the type of managed disk to create. Possible values are either Standard_LRS, StandardSSD_LRS, Premium_LRS or UltraSSD_LRS."
  default = {
    standard     = "Standard_LRS"
    standard_ssd = "StandardSSD_LRS"
    premium      = "Premium_LRS"
    ultra_ssd    = "UltraSSD_LRS"
  }
}

variable "data_disk_size_gb" {
  type = map(number)
  default = {
    minimal = 64
    BAK     = 1024
    DATA    = 1024
    LOGS    = 1024
    TEMPDB  = 512
  }
  description = "Specifies the size of the data disk in gigabytes."
}

variable "storage_image_reference" {
  type = list(object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  }))
  description = "This block provisions the Virtual Machine from one of two sources: an Azure Platform Image (e.g. Ubuntu/Windows Server) or a Custom Image"
  default = [{
    publisher = "microsoftsqlserver"
    offer     = "sql2022-ws2022"
    sku       = "enterprise-gen2"
    version   = "latest"
  }]
}

variable "availability_set_id" {
  type        = string
  description = "The ID of the Availability Set in which the Virtual Machine should exist."
}

variable "user_managed_identity_id" {
  type        = string
  description = "Specifies a list of User Assigned Managed Identity IDs to be assigned to this Virtual Machine."
}


variable "tags" {
  type        = map(string)
  description = " (Optional) A mapping of tags which should be assigned to this Virtual Machine Scale Set"
}
#endregion





