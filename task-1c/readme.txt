The platform is expanding into the EU. Data residency laws require that EU
customer data never leave EU-West-1. You must still maintain a single control
plane for deployments.​
How do you architect this? Describe your approach to cluster federation or
isolation, IAM boundary enforcement, and how your CI/CD pipeline enforces the
data residency constraint.
-----------------------

1. First, create region-specific Amazon EKS clusters, with all dependent resources deployed within the same region.
    For example:

    Region-specific databases
    Region-specific message queues
    Region-specific object storage and caching layers

    This ensures that EU customer data remains fully isolated within eu-west-1.

1. Enforce data residency controls using AWS Organizations SCPs (Service Control Policies). These policies would prevent services from replicating or creating resources outside approved regions.
    Examples:
    Block cross-region RDS replication
    Disable S3 replication to non-EU regions
    Restrict resource creation outside eu-west-1 for EU workloads
3. For continuous deployment, use GitOps tools such as Flux CD or Argo CD. Each cluster would independently pull only the manifests and configurations intended for its region. This keeps deployments centralized while maintaining regional isolation.
4. Since the application is multi-tenant, tenant-aware routing should be implemented.
Each request should include tenant or region metadata so traffic can be routed to the appropriate regional cluster.
    Example:
    EU tenants → routed only to eu-west-1
    Non-EU tenants → routed to their respective regional clusters

5. For disaster recovery,we can use multi cloud setup.