variable "name" {
  description = "Name of the Databricks workspace"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "managed_resource_group_name" {
  description = "Name of the managed resource group for Databricks"
  type        = string
}

variable "sku" {
  description = "SKU tier for the Databricks workspace (standard, premium, trial)"
  type        = string
  default     = "premium"
}

variable "tags" {
  description = "Tags to apply to the workspace"
  type        = map(string)
  default     = {}
}
