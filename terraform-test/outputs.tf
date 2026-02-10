output "resource_group_name" {
  description = "Name of the resource group"
  value       = module.rg.name
}

output "resource_group_id" {
  description = "ID of the resource group"
  value       = module.rg.id
}

output "environment_default_domain" {
  description = "Default domain of the Container Apps Environment"
  value       = module.containers.environment_default_domain
}

output "web_fqdn" {
  description = "FQDN of the web service"
  value       = module.containers.web_fqdn
}
