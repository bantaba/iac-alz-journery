variable "diagnostics_settings_name" {
  type        = string
  nullable    = false
  description = "Name of the diagnostics"
}

variable "target_resource_id" {
  type        = string
  nullable    = false
  description = ""
}

variable "storage_account_id" {
  type        = string
  nullable    = true
  description = ""
}

variable "log_analytics_workspace_id" {
  type        = string
  nullable    = true
  description = ""
}

variable "log_analytics_destination_type" {
  type     = string
  nullable = true
  default  = "Dedicated"
  validation {
    condition     = contains(["Dedicated", "AzureDiagnostics"], var.log_analytics_destination_type)
    error_message = "Possible values are \"AzureDiagnostics\" and \"Dedicated\" ."
  }
  description = "When set to Dedicated, logs sent to a Log Analytics workspace will go into resource specific tables, instead of the legacy AzureDiagnostics table."
}

variable "enabled_logs" {
  type    = list(string)
  default = []
}

variable "enabled_metrics" {
  type    = list(string)
  default = ["AllMetrics"]
}

variable "event_hub_name" {
  type     = string
  nullable = true
  default  = null
}

variable "event_hub_authorization_rule_id" {
  type     = string
  nullable = true
  default  = null
}