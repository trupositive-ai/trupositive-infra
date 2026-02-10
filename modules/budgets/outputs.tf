output "budget_ids" {
  description = "IDs of the created budgets"
  value       = { for k, v in azurerm_consumption_budget_resource_group.this : k => v.id }
}
