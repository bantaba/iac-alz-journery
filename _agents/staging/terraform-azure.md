# Terraform on Azure — Agent Rules

Apply these rules when writing, reviewing, or modifying Terraform code targeting Azure. Deviations must be justified in a comment or PR description.

# Terraform on Azure — Agent Rules

Apply these rules when writing, reviewing, or modifying Terraform code targeting Azure. Deviations must be justified in a comment or PR description.

## Repository layout

```
<repo-root>/
├── environments/           # dev/, staging/, prod/ — root configs only
├── modules/                # reusable modules organized by zones
│   ├── common/             # Shared naming, tagging, and logic
│   ├── platform/           # Foundational infrastructure (Network, Security, Observability, Automation)
│   └── workloads/          # Application-specific modules
└── tests/
```

Root configs (`environments/<env>/`) are thin: `main.tf` (module blocks), `providers.tf`, `backend.tf`, `versions.tf`, `terraform.tfvars` (values only, no secrets). Logic lives in modules.

## Module naming and structure

- Folder names: `kebab-case`, domain-first — `network-hub`, `aks-cluster`, `key-vault`, `sql-database`, `identity`, `monitoring`.
- One module = one cohesive domain. Split at ~400 lines of resource logic or when two unrelated domains appear.
- Never hardcode environment names, subscription IDs, regions, or `dev`/`prod` in resource names.
- Every module requires: `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`, `README.md`.
- Block order within any file: `terraform`/`provider` → `locals` → `data` → `resource` → `module`. One blank line between blocks.

## Zone Separation Rules

- **Platform vs. Workload**: Workload modules (in `modules/workloads/`) must only consume outputs from Platform modules (in `modules/platform/`).
- **Prohibition**: Workloads must never directly modify or manage Platform resources.
- **Common Logic**: All modules (Platform and Workload) must consume the modules in `src/modules/common/` for tagging and naming.

## Variables

- Every variable: explicit `type`, meaningful `description` (self-contained — no reading code required), `validation` block for constrained inputs.
- Required inputs (no default): name prefix, location, resource group, SKUs.
- Optional inputs: safe defaults (`enable_telemetry = false`, `tags = {}`).
- Group related settings in `object({})` types rather than flat prefixed names.
- Sensitive inputs: `sensitive = true`, noted in description. Never log or echo secret values.
- Name after what it configures: `private_endpoint_subnet_id` not `subnet_id_2`.

## Outputs

- Every output has a `description` — what it returns, its format, how it is consumed.
- Output resource IDs for cross-module consumption; names/FQDNs only when that is the deliverable.
- Sensitive outputs: `sensitive = true`, caller must store in Key Vault.
- Stable names — renaming an output is a breaking change requiring a semver bump and README changelog entry.
- Prefix with the module domain at root level: `virtual_network_id`, `firewall_private_ip`.

## Providers and state

- Pin versions with `~>` in both root and every module's `versions.tf`.
- Declare `provider "azurerm" { features {} }` only in root. Modules receive it implicitly.
- Remote state backend (Azure Storage or Terraform Cloud). Per-environment keys: `key = "dev/network.tfstate"`. Never commit `.tfstate` or `.tfstate.backup`.
- Separate state stacks for networking, identity, and workloads.
- Cross-stack references via `remote_state` data source or passed variables — never direct resource references.

## Resource rules

- Logical names: `azurerm_<service>_<purpose>` (e.g. `azurerm_linux_web_app_api`).
- `for_each` over `count` for all collections.
- `lifecycle { prevent_destroy = true }` on state storage accounts, Key Vaults, and production databases.
- Every resource sets `location`, `resource_group_name`, and `tags` from variables. Merge tags: `merge(var.tags, { module = "network-hub" })`.
- Naming convention (`wk-<workload>-<env>-<region>-<svc>`) defined once in locals or a shared module — not repeated per resource.

## Security defaults

- No secrets in tfvars, defaults, or code. Source from Key Vault (`data "azurerm_key_vault_secret"`).
- Private endpoints over public access; `public_network_access_enabled = false` where supported; TLS 1.2+; RBAC over access policies.
- Managed identities over client secrets; scope role assignments to the resource.
- Diagnostic settings and soft-delete/purge protection enabled by default, controlled by a variable.

## Module README (required sections)

1. Title + one-paragraph purpose
2. Resources created (bullet list)
3. Usage — copy-pasteable `module` block with realistic values
4. Inputs table — name, type, default, description
5. Outputs table — name, description
6. Requirements — TF/provider versions, required RBAC permissions
7. Notes — caveats, blast radius, cost warnings

Update README in the same commit as any variable, output, or default change.

## Change discipline

- Module interface = semver API. Adding optional vars/outputs is non-breaking. Renaming, removing, or changing a default is breaking — flag it.
- `terraform destroy` only on dev/sandbox. Never against `prod` without explicit user approval.
- Git rules → see `git-workflow.md`.

## Pre-task checklist

- [ ] `terraform fmt -recursive` — no diff
- [ ] `terraform validate` — passes in each touched root
- [ ] Every variable and output has a description
- [ ] No hardcoded environments, regions, or secrets
- [ ] `for_each` used for collections
- [ ] Tags on every taggable resource
- [ ] README updated for any interface change
- [ ] Git: explicit staging, conventional commit, interface + README together
