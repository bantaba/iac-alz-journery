module "common_naming" {
  source        = "../../common/naming"
  prefix        = var.prefix
  workload_name = var.workload_name
  environment   = var.environment
  region        = var.location
}

module "common_tags" {
  source       = "../../common/tags"
  project_name = "platform"
  environment  = var.environment
  owner        = "webapp-team"
  extra_tags   = var.extra_tags
}

resource "azurerm_app_service_plan" "default" {
  name                = module.common_naming.resource_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.app_service_sku
  tags                = module.common_tags.tags
}

resource "azurerm_linux_web_app" "default" {
  name                = "${module.common_naming.resource_name}-app"
  resource_group_name = var.resource_group_name
  location            = var.location
  plan                = azurerm_app_service_plan.default.id

  site_config {
    linux_s_container_instance_type = "Linux"
    enabled                         = true
    subnet_id                       = var.subnet_id
  }

  tags = module.common_tags.tags
}
