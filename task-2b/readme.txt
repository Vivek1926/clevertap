Task 2b — On-call runbook
=========================

Scenario: KubePodCrashLooping on prod event-ingestion (campaign events → Kafka).
First responder: on-call engineer with ~6 months experience.

Covers:
  - Initial triage (ordered checks)
  - Decision tree: rollback vs hotfix vs scale-out
  - Escalation criteria
  - Internal + customer comms templates
  - PIR checklist

Step 0: Acknowledge alert in PagerDuty/incident tool

Step 1: Check Pods Status & events

Run below commands to verify pod events
    ```
    kubectl get pods -n <namespace> -o wide
    kubectl describe pod <crashloop-pod> -n <namespace>
    ```

Note below errors:
    - `Restart Count`, `Last State` (Exit Code, Reason: OOMKilled, Error, Completed)
    - `Events` at bottom of describe (FailedScheduling, FailedMount, ImagePullBackOff)
    - Are **all** replicas crash looping or one AZ/node?

Based on above above errors some of the RCA:
- One pod / one node | Node issue, local disk
- `ImagePullBackOff` | Registry/tag/secret
- `CrashLoopBackOff` + Exit 137 | OOM
- `CrashLoopBackOff` + Exit 1 | App error
- `Pending` | Resources, affinity, PVC


2. Check logs of the Pods:

Run below command to check logs of the pods
    ```
    kubectl logs <pod> -n <namespace> 
    ```

Look for:
- Connection refused / timeout → Kafka, schema registry, Redis, etc.
- `OutOfMemoryError`, cannot allocate → memory limits
- Config parse errors, missing env var → bad config release
- Auth / TLS / cert errors → secrets or cert rotation


3. Rollback/Hotfix/Scale-out:

Rollback:
- New deployment, Helm revision, or flagged release in the last 1–2 hours.
- Logs show regressions tied to new version (new library, config key).
- Verify pods Running, restarts stable 5+ min, Kafka produce rate recovers, lag flat or falling.

Hotfix:

- Root cause is clear, fix is small (typo in env, wrong topic name, cert path).
- Rollback would break something else (e.g. DB migration only forward).
- Requires: second pair of eyes (peer or service owner) on the PR/commit before prod apply.
- Don't: experiment on prod without a rollback plan.

### Scale-out — 

- Pods stay healthy when they start (not crash looping).
- CPU/memory saturation observed, Kafka lag growing
- Don't scale if every new pod immediately crashes — fixes nothing and adds noise.

4. Escalation criteria

Service owner (event-ingestion) = Unknown crash reason after 20 min triage; app-specific flags; schema/format issues
Kafka platform = Broker outage, ACL/IAM, topic missing, cluster-wide produce failures
K8s platform = Node NotReady, control plane, CNI, PVC mount failures cluster-wide
Security = Suspected compromise, leaked secret in logs, unexpected outbound traffic
manager =  Customer-visible outage >30 min; need rollback approval; multiple services down

5. Post Incident Review

PIR document should capture incident summary, RCA, affected systems, Timeline, Resolution actions.