# Risk Register — Portfolio Demo Cloud System (PDCS)

**System**: Portfolio Demo Cloud System (PDCS)
**Baseline**: NIST 800-53 Rev 5 — Moderate
**Last Updated**: 2026-02-24
**Maintained By**: ISSO (sample)

> ⚠️ **Note**: This is a fictional risk register created for portfolio/demonstration purposes. All risks, likelihood scores, and treatment decisions are illustrative.

---

## Risk Scoring Key

| Likelihood | Description |
|-----------|-------------|
| High (3) | Likely to occur within 12 months given current controls |
| Moderate (2) | Possible within 12 months |
| Low (1) | Unlikely given current controls |

| Impact | Description |
|--------|-------------|
| High (3) | Significant data loss, extended outage, or regulatory violation |
| Moderate (2) | Limited data exposure, short outage, or compliance gap |
| Low (1) | Minimal operational or security impact |

**Risk Score** = Likelihood × Impact
**Risk Level**: Low (1–2) | Moderate (3–4) | High (6–9)

---

## Risk Entries

### RISK-001 — Overly Permissive IAM Roles

| Field | Value |
|-------|-------|
| **Risk ID** | RISK-001 |
| **Control Family** | Access Control (AC) |
| **Description** | Application roles may accumulate excess permissions over time due to ad hoc policy updates without formal review |
| **Threat Source** | Insider threat; privilege escalation by external actor |
| **Likelihood** | Moderate (2) |
| **Impact** | High (3) |
| **Risk Score** | **6 — HIGH** |
| **Current Controls** | IAM least privilege policy; permission boundaries; quarterly Access Analyzer review |
| **Treatment** | Mitigate — Implement formal access review cadence (quarterly); enforce permission boundaries on all roles |
| **Residual Risk** | Moderate (3) |
| **Status** | Open — In Progress |

---

### RISK-002 — Insufficient Audit Log Retention

| Field | Value |
|-------|-------|
| **Risk ID** | RISK-002 |
| **Control Family** | Audit & Accountability (AU) |
| **Description** | CloudTrail logs currently retained for 90 days in active S3; longer-term retention policy not yet formalized |
| **Threat Source** | Compliance finding during assessment; loss of forensic evidence |
| **Likelihood** | Low (1) |
| **Impact** | Moderate (2) |
| **Risk Score** | **2 — LOW** |
| **Current Controls** | CloudTrail enabled; S3 bucket retention active |
| **Treatment** | Mitigate — Add S3 lifecycle rule to transition to Glacier after 90 days; retain for 3 years per agency policy |
| **Residual Risk** | Low (1) |
| **Status** | Open — Planned (Q2) |

---

### RISK-003 — Unencrypted Data at Rest on RDS

| Field | Value |
|-------|-------|
| **Risk ID** | RISK-003 |
| **Control Family** | System & Communications Protection (SC) |
| **Description** | RDS instance encryption configuration was not validated during initial provisioning; encryption state unconfirmed |
| **Threat Source** | Data exposure if snapshot is accessed by unauthorized party |
| **Likelihood** | Low (1) |
| **Impact** | High (3) |
| **Risk Score** | **3 — MODERATE** |
| **Current Controls** | KMS key policies in place; AWS Config rule for encryption checks |
| **Treatment** | Mitigate — Validate encryption via AWS Config rule `rds-storage-encrypted`; re-provision if non-compliant |
| **Residual Risk** | Low (1) |
| **Status** | Open — Validation in Progress |

---

### RISK-004 — GuardDuty Finding Response SLA Not Defined

| Field | Value |
|-------|-------|
| **Risk ID** | RISK-004 |
| **Control Family** | Incident Response (IR) |
| **Description** | GuardDuty is enabled but there is no documented SLA or playbook for how quickly findings must be triaged and escalated |
| **Threat Source** | Delayed detection of active compromise; missed indicators |
| **Likelihood** | Moderate (2) |
| **Impact** | High (3) |
| **Risk Score** | **6 — HIGH** |
| **Current Controls** | GuardDuty enabled; Security Hub aggregation; SNS alerting |
| **Treatment** | Mitigate — Document IR playbook with finding severity tiers and response SLAs (Critical: 4h, High: 24h, Medium: 72h) |
| **Residual Risk** | Moderate (3) |
| **Status** | Open — In Progress |

---

### RISK-005 — No MFA on IAM Console Access

| Field | Value |
|-------|-------|
| **Risk ID** | RISK-005 |
| **Control Family** | Identification & Authentication (IA) |
| **Description** | IAM users with console access exist without MFA enforcement; SCP or IAM Condition not yet applied to require MFA |
| **Threat Source** | Account takeover via credential stuffing or phishing |
| **Likelihood** | Moderate (2) |
| **Impact** | High (3) |
| **Risk Score** | **6 — HIGH** |
| **Current Controls** | Strong password policy; CloudTrail logs all sign-in events |
| **Treatment** | Mitigate — Add SCP: Deny all actions if `aws:MultiFactorAuthPresent` is false; enforce MFA enrollment policy |
| **Residual Risk** | Low (1) |
| **Status** | Open — Priority Remediation |

---

### RISK-006 — Security Group Drift Over Time

| Field | Value |
|-------|-------|
| **Risk ID** | RISK-006 |
| **Control Family** | Configuration Management (CM) |
| **Description** | Security group rules may be modified ad hoc during troubleshooting and not reverted, creating unintended ingress paths |
| **Threat Source** | External attacker reaching internal services via open ports |
| **Likelihood** | Moderate (2) |
| **Impact** | Moderate (2) |
| **Risk Score** | **4 — MODERATE** |
| **Current Controls** | AWS Config rule for unrestricted SSH/RDP; CloudTrail logs sg changes |
| **Treatment** | Mitigate — Enable AWS Config managed rule `restricted-ssh`; CloudWatch Alarm on security group modification events |
| **Residual Risk** | Low (1) |
| **Status** | Open — Planned (Q1) |
