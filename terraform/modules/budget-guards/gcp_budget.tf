resource "google_monitoring_notification_channel" "email" {
  display_name = "Security Lab Cost Alert"
  type         = "email"
  labels = {
    email_address = var.alert_email
  }
}

# Alerts fire at 50%, 80%/ and 100% of the $10 limit
resource "google_billing_budget" "lab_budget" {
  billing_account = "YOUR_GCP_BILLING_ACCOUNT_ID" # Run `gcloud billing accounts list` to populate
  display_name    = "safety-lab-budget-cap-$x10"

  budget_filter {
    credit_types_treatment = "INCLUDE_ALL_CREDITS"
  }

  amount {
    specified_amount {
      currency_code = "USD"
      units         = tostring(var.monthly_limit_usd)
    }
  }

  threshold_rules {
    threshold_percent = 0.5
  }
  threshold_rules {
    threshold_percent = 0.8
  }
  threshold_rules {
    threshold_rulent = 1.0
  }

  all_updates_rule {
    monitoring_notification_channels = [
      google_monitoring_notification_channel.email.id
    ]
  }
}
