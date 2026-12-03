# Platform-as-a-Service (PaaS) Infrastructure

This repository manages Azure infrastructure using a "Platform-as-a-Service" model, separating foundational infrastructure from application deployments.

## Architecture Zones
- `src/modules/common/`: Shared naming, tagging, and standard variables.
- `src/modules/platform/`: Foundation layer (Network, Security, Observability, Automation).
- `src/modules/workloads/`: Application-specific modules consuming Platform outputs.

## Design Principles
- **Zone Separation**: Workloads must not modify Platform resources.
- **Thin Modules**: Each module focuses on a single responsibility.
- **Standardization**: All modules follow a 5-file structure (`main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`, `README.md`).
- **Tagging**: Every resource includes standardized tags from the `common` module.

## Quick Start
To use a workload module, consume the outputs from the platform zone:
```hcl
module "webapp" {
  source           = "../src/modules/workloads/webapp"
  hub_vnet_id      = data.terraform_remote_state.platform.outputs.hub_vnet_id
  subnet_id        = data.terraform_remote_state.platform.outputs.subnet_id
  # ... other required inputs
}
```

## Repository Structure
- `src/modules/common/`
- `src/modules/platform/`
- `src/modules/workloads/`

## Contribution Guidelines
- Follow the rules in `_agents/rules/00-rules.md`.
- Use Conventional Commits for all changes.
- Ensure all modules are formatted and validated before submission.
