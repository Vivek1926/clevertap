Design a unified observability architecture covering the four pillars: metrics, logs, traces, and
events. Your design should:
●​ Specify tooling choices for each pillar (you may use AWS-native, OSS, or commercial
tools — justify each)
●​ Define the data flow: collection → aggregation → storage → alerting
●​ Address cardinality management — a common scaling problem at 30B events/day
●​ Describe how you would implement SLO-based alerting (using error budget burn rate)
instead of threshold-based alerting, and why this reduces alert noise
-------------------

Will use Groundcover as the centralized observability platform as it provides support for metrics, logs, traces, and events using eBPF and OpenTelemetry.

Flow Explaination:
1. Applications and Kubernetes clusters send telemetry using OpenTelemetry and eBPF collectors.
2. Groundcover aggregates metrics, logs, traces, and events in a centralized platform.
3. Data is stored with different retention policies.
4. Alerts are sent to operational tools like Slack or PagerDuty.