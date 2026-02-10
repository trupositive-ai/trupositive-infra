output "environment_id" {
  description = "ID of the Container Apps Environment"
  value       = azurerm_container_app_environment.this.id
}

output "environment_default_domain" {
  description = "Default domain of the Container Apps Environment"
  value       = azurerm_container_app_environment.this.default_domain
}

output "worker_id" {
  description = "ID of the worker container app"
  value       = azurerm_container_app.worker.id
}

output "web_id" {
  description = "ID of the web service container app"
  value       = azurerm_container_app.web.id
}

output "web_fqdn" {
  description = "FQDN of the web service container app"
  value       = azurerm_container_app.web.latest_revision_fqdn
}

output "log_analytics_workspace_id" {
  description = "ID of the Log Analytics workspace"
  value       = azurerm_log_analytics_workspace.this.id
}
