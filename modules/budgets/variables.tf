variable "budgets" {
  description = "List of budget configurations"
  type = list(object({
    name                = string
    amount              = number
    resource_group_id   = string
    notification_emails = list(string)
  }))
}
