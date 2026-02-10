variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "env_name" {
  description = "Name of the Container Apps Environment"
  type        = string
}

variable "log_analytics_name" {
  description = "Name of the Log Analytics workspace"
  type        = string
}

variable "worker_name" {
  description = "Name of the worker container app"
  type        = string
}

variable "web_name" {
  description = "Name of the web service container app"
  type        = string
}

variable "worker_image" {
  description = "Container image for the worker app"
  type        = string
}

variable "web_image" {
  description = "Container image for the web service app"
  type        = string
}

variable "worker_min_replicas" {
  description = "Minimum number of worker replicas"
  type        = number
  default     = 1
}

variable "worker_max_replicas" {
  description = "Maximum number of worker replicas"
  type        = number
  default     = 10
}

variable "web_min_replicas" {
  description = "Minimum number of web service replicas"
  type        = number
  default     = 1
}

variable "web_max_replicas" {
  description = "Maximum number of web service replicas"
  type        = number
  default     = 5
}
