# infra/aws/provider.hcl
locals {
  account_config = read_terragrunt_config(find_in_parent_folders("account.hcl"))
  region_config  = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  
  region           = local.region_config.locals.region
  account          = local.account_config.locals.account
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOH
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.0.0"
    }
  }
}

provider "aws" {
  region = "${local.region}"

  ${local.assume_role_block}
}

# Provider configuration for DR region
provider "aws" {
  alias  = "dr"
  region = "${local.dr_region}"

  ${local.assume_role_block}
}
EOH
}

# Export merged config for child modules
inputs = merge(
  local.account_config.locals,
  local.region_config.locals
)
