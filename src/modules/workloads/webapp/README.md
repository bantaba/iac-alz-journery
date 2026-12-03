# Sample Web App Module
This module demonstrates the "Platform and Workload" separation model. It consumes foundational infrastructure from the `platform` zone and uses the `common` module for standardized naming and tagging.

## Path
`src/modules/workloads/webapp/`

## Resources Created
- `azurerm_linux_web_app`: A Linux-based Web App.
- `azurerm_app_service_plan`: The hosting plan for the Web App.

## Usage
```hcl
module "webapp" {
  source = "../../modules/workloads/webapp"

  # Inputs provided by the platform configuration
  hub_vnet_id          = var.hub_vnet_id
  vnet_id              = var.vnet_id
  subnet_id            = var.subnet_id
  resource_group_name = var.resource_group_name
  location             = var.location

  # Workload specific configuration
  workload_name       = "my-sample-app"
  app_service_sku     = "P1v2"

  # Extra tags
  extra_tags = {
    Department = "Engineering"
  }
}
```

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `hub_vnet_id` | `string` | - | The ID of the Hub Virtual Network (provided by Platform). |
| `vnet_id` | `string` | - | The ID of the Virtual Network (provided by Platform). |
| `subnet_id` | `string` | - | The ID of the Subnet for VNet Integration (provided by Platform). |
| `resource_group_name` | `string` | - | The name of the Resource Group. |
| `location` | `string` | - | The Azure region. |
| `workload_name` | `string` | - | The specific name of the workload. |
| `app_service_sku` | `string` | `"F1"` | The SKU for the App Service Plan. |
| `extra_tags` | `map(string)` | `{}` | Additional tags to include. |

## Outputs

| Name | Description |
| --- | --- |
| `webapp_url` | The FQDN of the deployed Web App. |
| `webapp_id` | The resource ID of the Web App. |

## Requirements
- Terraform >= 1.0.0
- provider.azurerm >= 3.0.0
- Required RBAC: `Contributor` on the target Resource Group.

## Notes
- This module is designed to be "thin" and follows the `common` naming/tagging logic.
- Ensure the `vnet_id` passed corresponds to a subnet where `public_network_access_enabled = false` is set if applying security best practices.
