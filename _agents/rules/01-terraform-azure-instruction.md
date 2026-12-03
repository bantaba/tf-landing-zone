# Terraform on Azure — Agent Rules

Apply when writing/reviewing/modifying Terraform for Azure. Deviations need comment/PR justification.

## Repository layout
```
<repo-root>/
├── environments/           # dev/, staging/, prod/ — root configs only
├── modules/                # reusable modules (main/vars/out/versions/README)
│   └── <module-name>/
└── tests/
```
Root: thin (`main.tf` with module blocks, `providers.tf`, `backend.tf`, `versions.tf`, `terraform.tfvars` no secrets). Logic in modules.

## Module naming/structure
- Folder: `kebab-case`, domain-first (`network-hub`, `aks-cluster`).
- One module = one domain; split at ~400 lines or unrelated domains.
- Never hardcode envs, subscriptions, regions, dev/prod in resource names.
- Required files: `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`, `README.md`.
- Block order per file: `terraform`/`provider` → `locals` → `data` → `resource` → `module`; blank line between blocks.

## Variables
- Every var: explicit type, description (self-contained), validation block.
- Required inputs (no default): name prefix, location, resource group, SKU.
- Optional inputs: safe defaults (`enable_telemetry = false`, `tags = {}`).
- Group related settings in `object({})`; don't use flat prefixed names.
- Sensitive: `sensitive = true` + description note; never log/echo secrets.
- Name after what it configures: `private_endpoint_subnet_id` not `subnet_id_2`.

## Outputs
- Every output needs description (what, format, consumption).
- Output resource IDs for cross-module; names/FQDNs only as deliverable.
- Sensitive: `sensitive = true`; caller stores in Key Vault.
- Stable names; rename = breaking change → semver bump + README changelog.
- Root prefix: module domain (`virtual_network_id`, `firewall_private_ip`).

## Providers & state
- Pin versions with `~>` in root + each module's `versions.tf`.
- Declare `provider "azurerm" { features {} }` only at root; modules inherit.
- Remote backend (Azure Storage or TF Cloud): `key = "dev/network.tfstate"`; never commit `.tfstate|*.backup`.
- Separate state stacks: networking, identity, workloads.
- Cross-stack refs via `remote_state` data source or variables — not direct resource refs.

## Resource rules
- Logical names: `azurerm_<service>_<purpose>` (`azurerm_linux_web_app_api`).
- `for_each` over `count` for collections.
- `lifecycle { prevent_destroy = true }` on storage accounts, Key Vaults, prod databases.
- Set `location`, `resource_group_name`, `tags` from vars; merge: `merge(var.tags, { module = "network-hub" })`.
- Naming convention (`wk-<workload>-<env>-<region>-<svc>`) defined once in locals/shared module.

## Security defaults
- No secrets in tfvars/defaults/code; source from Key Vault (`data "azurerm_key_vault_secret"`).
- Private endpoints over public access; `public_network_access_enabled = false` where supported; TLS 1.2+; RBAC > access policies.
- Managed identities over client secrets; scope role assignments to resource.
- Diagnostic settings + soft-delete/purge protection enabled by default (var-controlled).

## Module README (7 sections)
1. Title + purpose paragraph  
2. Resources created (bullets)  
3. Usage: copy-pasteable `module` block  
4. Inputs table: name, type, default, description  
5. Outputs table: name, description  
6. Requirements: TF/provider versions, RBAC permissions  
7. Notes: caveats, blast radius, cost warnings

Update README same commit as any var/output/default change.

## Change discipline
- Module interface = semver API. Adding optional vars/outputs: non-breaking. Renaming/removing/changing default: breaking → flag it.
- `terraform destroy`: dev/sandbox only; never prod without explicit approval.
- Git rules: see `git-workflow.md`.

## Pre-task checklist (all apply)
- [ ] `terraform fmt -recursive` — no diff  
- [ ] `terraform validate` passes in each touched root  
- [ ] Every var/output has description  
- [ ] No hardcoded envs, regions, secrets  
- [ ] `for_each` for collections  
- [ ] Tags on all taggable resources  
- [ ] README updated for interface changes  
- [ ] Git: explicit staging, conventional commit, interface + README together
