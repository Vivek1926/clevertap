We can use Terragrunt so dev/prod/staging don't share one state file.
Will have a common modules present in the task-1a folder. This common modules can be use by the terragrunt to configure infra in multiple accounts and multiple regions.

Rough layout
------------

  task-1a/          modules only
  task-1b/
    root.hcl, provider.hcl
    dev/account.hcl
      us-east-1/region.hcl
        vpc/terragrunt.hcl
        eks/terragrunt.hcl
      ap-south-1/...
    prod/...
    staging/...


Multiple accounts + Multiple regions
--------------------------------------

Each account is a folder under task-1b/ — dev, prod, etc. account.hcl file have common specifications related to account.
Inside each account have multiple regions such as us-east-1, ap-south-1 etc. region.hcl file have common specifications related to each region.

Each module (vpc, eks, …) gets its own state. root.hcl names states like:
  dev-us-east-1-vpc
  prod-ap-south-1-vpc

So if someone breaks dev, prod's state is untouched.

Several teams, one repo
-----------------------

Remote state and locking can be configured in root.hcl using S3 and DynamoDB. Terraform state files are stored in a central S3 bucket, while state locking and consistency is provided by a DynamoDB table. This prevents concurrent operations from interfering with each other and keeps state safe across teams and accounts. 
Each environment/account/module gets its own state key (e.g. dev-us-east-1-vpc).


What tooling would you introduce to detect and alert on infrastructure drift? How would
you handle drift remediation?
-----------------------

1. The simplest approach would be to have a CI/CD pipeline that runs at scheduled intervals and executes a Terraform plan. If any drift or difference is detected in the plan output, the pipeline should trigger an alert.
2. To identify who modified a resource, AWS CloudTrail logging should be enabled, as it provides detailed audit logs of all infrastructure changes and API activities.
3. To prevent accidental or unauthorized infrastructure changes, proper least-privilege IAM access controls should be implemented at the user and role level