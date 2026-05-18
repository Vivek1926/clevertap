As a Staff Engineer, you are not just expected to cut costs once — you are
expected to institutionalize cost visibility.​
Describe the tagging strategy, showback/chargeback model, and alerting
thresholds you would put in place so that engineering teams own their own cloud
spend.
------------------------------------------

1. Create a mandatory tagging strategy and enforce it using SCPs in AWS so that no resource can be created without required tags such as:.
2. In Kubernetes clusters, create ResourceQuotas and LimitRanges to restrict unnecessary CPU and memory consumption.
3. Create budget-level alerts and anomaly detection for different consumption thresholds
4. Apply governance policies so users can create only whitelisted VM and RDS instance types.