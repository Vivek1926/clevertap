# infra/root.hcl
locals {

  # Extract path components for state key
  # Path format: infra/aws/{account}/{region}/{module}
  path_parts = split("/", get_terragrunt_dir())
  infra_index = index(local.path_parts, "infra")
  
  # Module name for state key
  module_name = basename(get_terragrunt_dir())
  
  # Extract account and region from path
  account = local.infra_index != -1 ? local.path_parts[local.infra_index + 2] : "unknown"
  region  = local.infra_index != -1 ? local.path_parts[local.infra_index + 3] : "unknown"
  
  state_key = "${local.account}-${local.region}-${local.module_name}"
}

generate "backend" {
  path      = "backend.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOH
terraform {
  backend "http" {
    address        = "${local.backend_address}/terraform/state/${local.state_key}"
    lock_address   = "${local.backend_address}/terraform/state/${local.state_key}/lock"
    unlock_address = "${local.backend_address}/terraform/state/${local.state_key}/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    username       = "${local.backend_username}"
    password       = "${local.backend_password}"
  }
}
EOH
}
