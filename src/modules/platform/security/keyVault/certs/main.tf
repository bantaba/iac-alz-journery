resource "azurerm_key_vault_certificate" "cert" {
  name         = var.cert_name
  key_vault_id = var.key_vault_id
  certificate_policy {
    issuer_parameters {
      name = var.cert_issuer_name
    }

    key_properties {
      exportable = var.key_exportable
      key_size   = var.key_size
      key_type   = var.key_type
      reuse_key  = var.reuse_key
    }

    lifetime_action {
      action {
        action_type = var.lifetime_action
      }
      trigger {
        lifetime_percentage = var.trigger_lifetime_percentage
        days_before_expiry  = var.trigger_days_before_expiry
      }
    }

    secret_properties {
      content_type = var.content_type
    }

    x509_certificate_properties {
      extended_key_usage = []
      key_usage          = []
      subject            = var.subject
      subject_alternative_names {
        dns_names = var.san_dns_names
        emails    = var.san_emails
        upns      = var.san_upns
      }
      validity_in_months = var.validity_period_in_months
    }
  }
  tags = var.tags
}