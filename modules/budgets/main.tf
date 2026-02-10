resource "azurerm_consumption_budget_resource_group" "this" {
  for_each = { for b in var.budgets : b.name => b }

  name              = each.value.name
  resource_group_id = each.value.resource_group_id

  amount     = each.value.amount
  time_grain = "Monthly"

  time_period {
    start_date = formatdate("YYYY-MM-01'T'00:00:00Z", timestamp())
  }

  notification {
    enabled        = true
    operator       = "GreaterThanOrEqualTo"
    threshold      = 80
    threshold_type = "Actual"

    contact_emails = each.value.notification_emails
  }

  notification {
    enabled        = true
    operator       = "GreaterThanOrEqualTo"
    threshold      = 100
    threshold_type = "Forecasted"

    contact_emails = each.value.notification_emails
  }

  lifecycle {
    ignore_changes = [time_period]
  }
}
