You discover that 60% of alerts are auto-resolving within 5 minutes with no human
action. The on-call team is experiencing fatigue.​What is your systematic approach to reducing alert noise? Walk through how
you would audit, classify, and remediate the alert backlog. What metrics would you
use to measure the health of your alerting system going forward?
-------------

1. Tune Alert Conditions

Instead of having CPU > 80% for 1 minute, use longer evaluation windows such as CPU > 80% for 15 minutes

2. Use SLO base alert

Instead of having alerts on cpu and memory have user impact flows such as failed requests, latency increases.

3. Alert Suppression During Known Events

Suppress aleters during maintenance windows