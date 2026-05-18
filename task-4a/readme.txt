Quick wins (Week 1–2)
-------------------------------

- Enable Cost Allocation Tags to have visibility
- Enable S3 lifecycle for data to be stored
- Delete unused EBS volumes, EFS Volumes
- Old snapshots of EBS, EFS & RDS should be remove  
- Shut down non-production environments during non-working hours where applicable.

Medium-term (Month 1–2)
---------------------------------

- Perform CPU and memory utilization analysis over a defined duration (2–4 weeks) and rightsize:
    - EC2 instances
    - RDS instances
    - ElastiCache nodes
    - Kubernetes worker nodes
- Use latest generation of instances
- Migrate to ARM infrastucture as it is relativly cheaper as compare to x86
- Use Karpenter for Auto scaling of Node groups in Kubernetess
- Configure mixed Spot + On-Demand node groups for stateless workloads to reduce compute cost
- Optimize logging retention policies in monitoring platforms to reduce storage overhead

Architecture changes:
----------------------------------
- Reduce heavy cross-region data transfer by moving workloads closer to their primary data sources.
- If possible aws servless or manage services
- Review DR and backup strategy to avoid unnecessary cross-region snapshot replication
