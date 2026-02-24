# Plan of Action & Milestones (POA&M) — Portfolio Demo Cloud System (PDCS)

**System**: Portfolio Demo Cloud System (PDCS)
**Baseline**: NIST 800-53 Rev 5 — Moderate
**Reporting Period**: Q1 2026
**Maintained By**: ISSO (sample)

> ⚠️ **Note**: This is a fictional POA&M created for portfolio/demonstration purposes. All findings, dates, and personnel are simulated.

---

## About POA&M

A Plan of Action & Milestones documents known security weaknesses, identifies responsible parties, tracks remediation progress, and provides the Authorizing Official visibility into the system's security posture. It is a living document updated after each assessment, audit, or finding.

---

## Summary

| Metric | Count |
|--------|-------|
| Total Open Items | 4 |
| High Risk | 2 |
| Moderate Risk | 2 |
| Low Risk | 0 |
| Items Scheduled for Remediation This Quarter | 3 |
| Overdue Items | 0 |

---

## POA&M Entries

---

### POA&M-001 — MFA Not Enforced for IAM Console Users

| Field | Value |
|-------|-------|
| **POA&M ID** | POA&M-001 |
| **Weakness** | IAM users with console access are not required to have MFA enabled |
| **Related Risk** | RISK-005 |
| **Related Control** | IA-3, IA-5 |
| **Finding Source** | Internal self-assessment |
| **Severity** | High |
| **Discovery Date** | 2026-01-15 |
| **Scheduled Completion** | 2026-03-01 |
| **Responsible Party** | System Administrator |
| **Milestones** | 1. Audit all IAM users with console access (complete) <br>2. Apply SCP denying non-MFA actions (in progress) <br>3. Enforce MFA enrollment for all existing accounts (planned) |
| **Resources Required** | AWS Organization SCP; IAM policy update |
| **Status** | In Progress |
| **Notes** | High priority — root cause is lack of baseline SCP during initial provisioning |

---

### POA&M-002 — Incident Response Playbook Not Documented

| Field | Value |
|-------|-------|
| **POA&M ID** | POA&M-002 |
| **Weakness** | No documented SLAs or escalation paths for GuardDuty findings; verbal process only |
| **Related Risk** | RISK-004 |
| **Related Control** | IR-4, IR-5, IR-8 |
| **Finding Source** | Internal self-assessment |
| **Severity** | High |
| **Discovery Date** | 2026-01-20 |
| **Scheduled Completion** | 2026-03-15 |
| **Responsible Party** | ISSO |
| **Milestones** | 1. Draft IR playbook with finding severity tiers (in progress) <br>2. Define escalation matrix and contact list (planned) <br>3. Conduct tabletop exercise against a simulated GuardDuty alert (planned) |
| **Resources Required** | ISSO time; collaboration with system owner |
| **Status** | In Progress |
| **Notes** | Critical for any ATO condition; AO expects IR procedure documentation at time of authorization |

---

### POA&M-003 — Audit Log Retention Policy Not Formalized

| Field | Value |
|-------|-------|
| **POA&M ID** | POA&M-003 |
| **Weakness** | CloudTrail logs retained 90 days in active S3; no lifecycle rule to archive to Glacier for 3-year retention requirement |
| **Related Risk** | RISK-002 |
| **Related Control** | AU-9, AU-11 |
| **Finding Source** | Internal self-assessment |
| **Severity** | Moderate |
| **Discovery Date** | 2026-01-20 |
| **Scheduled Completion** | 2026-04-01 |
| **Responsible Party** | System Administrator |
| **Milestones** | 1. Document retention requirement from agency policy (planned) <br>2. Configure S3 lifecycle rule: Active → IA after 90 days → Glacier after 1 year (planned) <br>3. Validate with AWS Config rule |
| **Resources Required** | Terraform update to S3 lifecycle configuration |
| **Status** | Open — Planned Q2 |
| **Notes** | Low operational urgency but required for compliance documentation completeness |

---

### POA&M-004 — Security Group Drift Risk Not Fully Controlled

| Field | Value |
|-------|-------|
| **POA&M ID** | POA&M-004 |
| **Weakness** | Security group modifications are logged but no automated reversion or alarm is configured; drift possible during incident response |
| **Related Risk** | RISK-006 |
| **Related Control** | CM-6, CM-7, SI-4 |
| **Finding Source** | Internal self-assessment |
| **Severity** | Moderate |
| **Discovery Date** | 2026-02-01 |
| **Scheduled Completion** | 2026-03-30 |
| **Responsible Party** | System Administrator |
| **Milestones** | 1. Enable AWS Config managed rule `restricted-ssh` and `restricted-common-ports` (in progress) <br>2. Create CloudWatch Alarm on `AuthorizeSecurityGroupIngress` API calls (planned) <br>3. Document exception process for temporary rule changes during incidents (planned) |
| **Resources Required** | AWS Config rule configuration; CloudWatch metric filter + alarm |
| **Status** | In Progress |
| **Notes** | Exception process is key — rule changes during IR must be documented and reverted within 24h |
