locals {
  env      = terraform.workspace
  services = ["web", "api", "worker"]

  prefix = lower("lz-${local.env}") #lower("${var.org}-${var.project}-${local.env}-${var.location_abbr}")

  # Resource/infra containers
  resource_group = {
    main = "${local.prefix}-rg"
  }

  # Network bucket (IaaS foundation)
  network = {
    vnet_name             = "${local.prefix}"
    netmgr_name           = "${local.prefix}-netmgr"
    nwmgr_ng              = "${local.prefix}-nwmgr_ng"
    nwmgr_cc              = "${local.prefix}-nwmgr_cc"
    subnet_app_name       = "${local.prefix}-snet-app"
    subnet_vm_name        = "${local.prefix}-snet-vm"
    subnet_private_endpts = "${local.prefix}-snet-private"
    nsg_name              = "${local.prefix}-nsg"
    pip_name              = "${local.prefix}-pip"
    lb_name               = "${local.prefix}-lb"
  }

  # Security/IAM bucket
  security = {
    key_vault_name = "${local.prefix}-kv"
    kv_secret_name = "${local.prefix}-kvs"
    # optionally: role assignment scopes later, if you model them in locals too
  }

  # Shared data bucket (commonly used by PaaS/IaaS)
  data = {
    # must be globally unique; transform/truncate/append suffix in actual code
    storage_account_name   = replace(lower("${local.prefix}sa"), "-", "")
    storage_container_name = replace(lower("${local.prefix}sa-container"), "-", "")
    storage_blob_name      = replace(lower("${local.prefix}sa_blob"), "-", "")
    log_analytics_name     = "${local.prefix}-law"
  }

  # IaaS compute bucket (VM/VMSS)
  compute_iaas = {
    # Single VM examples
    vm_name = {
      web    = "${local.prefix}-vm-web"
      api    = "${local.prefix}-vm-api"
      worker = "${local.prefix}-vm-worker"
    }

    # VMSS examples (scale sets)
    vmss_name = {
      web    = "${local.prefix}-vmss-web"
      api    = "${local.prefix}-vmss-api"
      worker = "${local.prefix}-vmss-worker"
    }

    # Optionally: shared images/extensions names
    vm_extension   = "${local.prefix}-vm-ext"
    vmss_extension = "${local.prefix}-vmss-ext"
  }

  # PaaS compute bucket
  compute_paas = {
    app_service_plan_name = "${local.prefix}-asp"
    web_app_name = {
      web    = "${local.prefix}-web"
      api    = "${local.prefix}-api"
      worker = "${local.prefix}-worker"
    }
  }

  # Observability bucket
  observability = {
    app_insights_name = "${local.prefix}-ai"
    law_name          = "${local.prefix}-law" # Log Analytics Workspace	LAW → Workspace
    # lals- → Linked Service
    lasi_name = "${local.prefix}-lasi" #- → Storage Insights
    # lalsa- → Linked Storage Account
    # dcr- → Data Collection Rule
    # dce- → Data Collection Endpoint    
    # Data Collection Rule	DCR
    # Data Collection Endpoint	DCE
    # Azure Monitor Agent	AMA
    # Action Group	AG
    # Alert Rule	AR
    # Scheduled Query Rule	SQR
    # Log Analytics Linked Service	LALS
    # Log Analytics Storage Insights	LASI

  }

  # other bucket
  automation = {
    aa_acct_name = "${local.prefix}-aa"
  }

  ## Role Definition Ids
  role_def_ids = {
    "Contributor"               = "b24988ac-6180-42a0-ab88-20f7382dd24c"
    "Reader"                    = "acdd72a7-3385-48ef-bd42-f606fba81ae7"
    "User Access Administrator" = "18d7d88d-d35e-4fb5-a5c3-7773c20a72d9"

    "Key Vault Administrator"    = "00482a5a-887f-4fb3-b363-3b7fe8e74483"
    "Key Vault Secrets User"     = "4633458b-17de-408a-b874-0445c86b69e6"
    "Key Vault Reader"           = "21090545-7ca7-4776-b22c-e363652d74d2"
    "Key Vault Secrets Officer"  = "b86a8fe4-44ce-4948-aee5-eccb2c155cd7"
    "Key Vault Crypto User"      = "12338af0-0e69-4776-bea7-57ae8d297424"
    "Key Vault Crypto Officer"   = "14b46e9e-c2b7-41b4-b07b-48a6ebf60603"
    "Key Vault Certificate User" = "db79e9a7-68ee-4b58-9aeb-b90e7c24fcba"

    "Storage Blob Data Owner"       = "b7e6dc6d-f1e8-4753-8033-0f276bb0955b"
    "Storage Blob Data Contributor" = "ba92f5b4-2d11-453d-a403-e96b0029c9fe"
    "Storage Blob Data Reader"      = "2a2b9908-6ea1-4ae2-8e65-a410df84e7d1"

    "Virtual Machine Contributor" = "9980e02c-c2be-4d73-94e8-173b1dc7cf3c"
    "Network Contributor"         = "4d97b98b-1d4f-4787-a291-c67834d212e7"

    "Security Admin"  = "fb1c8493-542b-48eb-b624-b4c8fea62acd"
    "Security Reader" = "39bc4728-0917-49c7-9d2c-d95423bc2eb4"
  }

  # Map root variables to the vnet module's expected configuration
  vnet_configs = {
    hub         = {
      name           = "hub-vnet"
      address_space  = [var.hub_vnet_address]
      resource_group = var.platform_rg_name["network"]
    }
    spoke-iaas  = {
      name           = "iaas-vnet"
      address_space  = [var.spoke_vnet_address_iaas]
      resource_group = var.workload_rg_name["iaas"]
    }
    spoke-paas  = {
      name           = "paas-vnet"
      address_space  = [var.spoke_vnet_address_paas]
      resource_group = var.workload_rg_name["paas"]
    }
    spoke-micro = {
      name           = "micro-vnet"
      address_space  = [var.spoke_vnet_address_micro]
      resource_group = var.workload_rg_name["micro"]
    }
  }
}
