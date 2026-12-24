# Managed Identity Module

This module manages the creation of Azure Managed Identities.

## Usage

```hcl
module "identity" {
  source             = "../modules/platform/identity"
  resource_group_name = "rg-identity-prod"
  workload_name      = "app-service"
  environment         = "prod"
  region              = "eastus"
}
```
