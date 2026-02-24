# NIST 800-53 Baselines Notes

> SP 800-53 Rev 5 (current as of 2021) — reference for cloud security control selection

## What Are Baselines?

NIST 800-53B defines three control **baselines** aligned to impact levels. You pick the baseline based on FIPS 199 categorization, then tailor up or down.

| Baseline | Impact Level | Control Count (approx) |
|----------|------------|----------------------|
| Low | Low | ~100 controls |
| Moderate | Moderate | ~~290 controls |
| High | High | ~~370 controls |

> **Interview tip**: "Moderate is the baseline for most federal civilian systems. That's what FedRAMP Moderate maps to as well."

---

## Key Controls For Cloud Environments

### AC — Access Control

| Control | What It Requires | AWS Implementation |
|---------|----------------|-------------------|
| AC-2 | Account management — create, modify, disable | IAM lifecycle + automation |
| AC-3 | Access enforcement | IAM policies + resource policies |
| AC-4 | Information flow enforcement | SGs, NACLs, VPC routing |
| AC-6 | Least privilege | Scoped IAM roles + permission boundaries |
| AC-17 | Remote access | VPN, SSM Session Manager, MFA |

### AU — Audit and Accountability

| Control | What It Requires | AWS Implementation |
|---------|----------------|-------------------|
| AU-2 | Event logging | CloudTrail enabled org-wide |
| AU-3 | Audit record content | CloudTrail includes user, time, resource |
| AU-6 | Audit review and analysis | CloudWatch Alarms + log insights |
| AU-9 | Protection of audit info | S3 bucket + CloudTrail log file validation |
| AU-12 | Audit record generation | CloudTrail + VPC Flow Logs + App logs |

### SC — System Communications Protection

| Control | What It Requires | AWS Implementation |
|---------|----------------|-------------------|
| SC-5 | DoS protection | Shield, WAF rate limiting |
| SC-7 | Boundary protection | VPC + SGs + NACLs + private subnets |
| SC-8 | Transmission confidentiality | TLS 1.2/1.3 + ACM certs |
| SC-12 | Cryptographic key management | KMS + key rotation |
| SC-28 | Protection at rest | S3/EBS/RDS encryption |

### CM — Configuration Management

| Control | What It Requires | AWS Implementation |
|---------|----------------|-------------------|
| CM-2 | Baseline configuration | IaC (Terraform/CloudFormation) |
| CM-6 | Configuration settings | AWS Config Rules + SSM |
| CM-7 | Least functionality | Minimize exposed services/ports |
| CM-8 | System inventory | Config inventory + tagging |

### IR — Incident Response

| Control | What It Requires | AWS Implementation |
|---------|----------------|-------------------|
| IR-4 | Incident handling | Documented runbooks |
| IR-5 | Incident monitoring | GuardDuty + Security Hub |
| IR-6 | Incident reporting | Documented escalation paths |

### SI — System and Information Integrity

| Control | What It Requires | AWS Implementation |
|---------|----------------|-------------------|
| SI-2 | Flaw remediation | Patch management + Inspector |
| SI-3 | Malware protection | GuardDuty + endpoint controls |
| SI-4 | System monitoring | CloudWatch metrics + alarms |
| SI-7 | Software integrity | AWS Config + immutable infra |

---

## Tailoring Notes

- **Add controls** when threat environment is higher than baseline assumes
- **Remove controls** only with documented justification and risk acceptance
- **Compensating controls** when base control isn't feasible
- **Inherited controls** — many physical/environmental controls are AWS-inherited (mark as "Inherited from CSP" in SSP)
