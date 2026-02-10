variable "worker_image" {}
variable "web_image" {}

module "rg" {
  source   = "../modules/rg"
  name     = "rg-terraform-test"
  location = "westeurope"

  tags = {
    Environment = "Dev"
    Application = "Tangent"
    Purpose     = "TerraformTest"
    Ephemeral   = "true"
    ManagedBy   = "Terraform"
  }
}

module "containers" {
  source              = "../modules/container_apps_stack"
  resource_group_name = module.rg.name
  location            = module.rg.location
  tags                = module.rg.tags

  env_name           = "rg-terraform-test-ca-env"
  log_analytics_name = "rg-terraform-test-law"

  worker_name  = "tangent-worker"
  web_name     = "tangent-web-service"
  worker_image = var.worker_image
  web_image    = var.web_image

  worker_min_replicas = 0
  worker_max_replicas = 2
  web_min_replicas    = 0
  web_max_replicas    = 2
}
