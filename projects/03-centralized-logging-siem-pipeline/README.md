# Project 03: Centralized Logging / SIEM-lite Pipeline

## Overview

Builds a centralized, automated logging pipeline on AWS that collects, streams, stores, queries, and alerts on security-relevant events. Integrates native AWS detection services (GuardDuty, Security Hub) to achieve a SIEM-lite posture without requiring a third-party tool.

This project directly supports the continuous monitoring (CA-7) and audit logging (AU family) control families — critical in any FISMA/FedRAMP environment.

---

## Architecture

```
CloudTrail (all regions)          VPC Flow Logs
       │                                │
       └──────────┬─────────────────────┘
                  ▼
        CloudWatch Log Groups
                  │
          ┌───────┴────────┐
          ▼                ▼
   CloudWatch Alarms    Kinesis Data Firehose
   (real-time alerts)          │
          │                   ▼
          ▼             S3 Bucket (log archive)
       SNS Topic               │
   (email / PagerDuty)         ▼
                          Athena Queries
                       (ad hoc investigation)

GuardDuty ──► Security Hub ──► CloudWatch Events ──► SNS
```

**Design principle**: Logs flow from source to durable archive (S3), with real-time alerting branched via CloudWatch Alarms and GuardDuty findings — all without third-party agents.

---

## Detection Scenarios

| Scenario | Source | Alert Mechanism |
|----------|--------|----------------|
| Root account login | CloudTrail | CloudWatch Alarm → SNS |
| Console sign-in without MFA | CloudTrail | CloudWatch Alarm → SNS |
| Unapproved API calls (access denied flood) | CloudTrail | CloudWatch Alarm → SNS |
| IAM policy change | CloudTrail | CloudWatch Alarm → SNS |
| Security group rule change | CloudTrail | CloudWatch Alarm → SNS |
| Port scanning / recon activity | VPC Flow Logs + GuardDuty | GuardDuty finding → Security Hub |
| Crypto mining (unusual EC2 network traffic) | GuardDuty | GuardDuty finding → Security Hub |
| SSH brute force | GuardDuty | GuardDuty finding → Security Hub |

---

## NIST Alignment

| Control | Title | Implementation |
|---------|-------|----------------|
| AU-2 | Event Logging | CloudTrail enabled all regions; VPC Flow Logs on all VPCs |
| AU-3 | Content of Audit Records | CloudTrail captures who, what, when, from where |
| AU-6 | Audit Review & Analysis | CloudWatch Insights + Athena for ad hoc analysis |
| AU-9 | Protection of Audit Information | S3 bucket: versioning, MFA delete, SSE-KMS |
| AU-12 | Audit Record Generation | All API calls logged; VPC Flow Logs capture accepted/rejected traffic |
| CA-7 | Continuous Monitoring | GuardDuty + Security Hub provide automated ongoing assessment |
| IR-5 | Incident Monitoring | GuardDuty findings flow to Security Hub for centralized triage |
| SI-4 | System Monitoring | CloudWatch Alarms + GuardDuty = automated anomaly detection |

---

## Key Artifacts

| File | Purpose |
|------|---------|
| `infra/cloudwatch-alarms.tf` | Terraform for CloudWatch metric filters + alarms |
| `infra/kinesis-firehose.tf` | Kinesis Firehose delivery stream to S3 |
| `infra/guardduty.tf` | GuardDuty enablement + finding export |
| `queries/athena-examples.sql` | Sample Athena queries for CloudTrail investigation |
| `controls/nist-800-53-mapping.md` | Full control implementation statements |
| `evidence/` | Alarm trigger screenshots, GuardDuty finding samples |

---

## Implementation Notes

> 🔨 **In Progress** — Infrastructure code and detection queries in development.

Build sequence:
1. Enable CloudTrail (all regions, management events + data events)
2. Enable VPC Flow Logs → CloudWatch Log Group
3. Configure metric filters for each detection scenario
4. Create CloudWatch Alarms → SNS topic (email notification)
5. Set up Kinesis Firehose → S3 for durable log archive
6. Enable GuardDuty → publish findings to Security Hub
7. Create Athena table over the S3 log bucket for ad hoc queries

---

## Lessons Learned

- CloudWatch metric filters require precise filter patterns — test against sample log events before deploying alarms
- GuardDuty and Security Hub have a "finding normalization" step; raw findings need context to be actionable
- Kinesis Firehose buffer windows mean logs may be delayed 60–900 seconds to S3 — plan Athena queries accordingly
- S3 lifecycle rules are essential: compress to Glacier after 90 days to control cost

---

## References

- [NIST SP 800-92 — Guide to Computer Security Log Management](https://csrc.nist.gov/publications/detail/sp/800-92/final)
- [AWS CloudTrail Best Practices](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/best-practices-security.html)
- [Amazon GuardDuty Findings](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings.html)
