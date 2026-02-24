# Project 03: Centralized Logging / SIEM-lite Pipeline

## Overview

Built a centralized cloud security logging pipeline that aggregates CloudTrail, VPC Flow Logs, and application logs into a searchable, alertable system. Simulates the detection-engineering mindset of a SIEM environment using native AWS services. Aligned to NIST AU-6 and SI-4 monitoring controls.

---

## Architecture

```
CloudTrail ─────────────────────────────────┐
VPC Flow Logs ──────┬─► CloudWatch Logs ────┼──► CloudWatch Alarms
Application Logs ───┘         ↓             │
                        Log Insights       Kinesis → S3/Athena (queryable)
                         Queries           │
                              └────────────► SNS → Email/Slack
```

---

## Security Goals

| Threat | Detection Method |
|--------|----------------|
| Root account login | CloudTrail metric filter + alarm |
| Security group opened to 0.0.0.0/0 | CloudTrail event + Config rule |
| Unusual API call volume | CloudWatch anomaly detection |
| GuardDuty finding | EventBridge → SNS alert |

---

## NIST Alignment

| Control | Title | Implementation |
|---------|-------|---------------|
| AU-6 | Audit Review | CloudWatch alarms on key security events |
| AU-6(1) | Automated Review | Automated alerting — no manual log review required |
| SI-4 | System Monitoring | GuardDuty + CloudWatch anomaly detection |
| SI-4(2) | Automated Monitoring | EventBridge rules for automated response |
| IR-5 | Incident Monitoring | All alerts route to centralized SNS topic |

---

## Implementation Notes

> 🔨 **In Progress** — Add CloudWatch metric filters, alarm configs, Athena queries, and evidence as you build.

Key files to add:
- `infra/` — CloudWatch log groups, metric filters, alarms, Kinesis configs
- `controls/nist-800-53-mapping.md`
- `evidence/` — Alarm triggered screenshots, sample Athena query results

---

## Lessons Learned

*(Fill in after implementation)*
