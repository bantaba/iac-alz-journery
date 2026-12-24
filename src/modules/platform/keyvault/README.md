# Key Vault Module

This module manages the creation of an Azure Key Vault.

## Usage

```hcl
module "keyvault" {
  source             = "../modules/platform/keyvault"
  resource_group_name = "rg-keyvault-prod"
  workload_name      = "app-service"
  environment         = "prod"
  region              = "eastus"
}
```
