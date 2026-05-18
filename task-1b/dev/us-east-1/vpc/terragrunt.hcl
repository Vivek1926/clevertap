include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "provider" {
  path   = find_in_parent_folders("provider.hcl")
  expose = true
}

terraform {
  source = "${get_repo_root()}/task-1a//vpc"
}

inputs = {
  name = test-vpc
  cidr_block = "10.0.0.0/16"
}
