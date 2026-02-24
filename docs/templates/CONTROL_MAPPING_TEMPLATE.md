# Control Mapping — NIST 800-53 Rev 5

**Project**: *(project name)*
**Impact Level**: Low / Moderate / High
**Date**: *(date)*

---

## Control Implementation Summary

| Control ID | Family | Control Title | Implementation Summary | Evidence Location |
|-----------|--------|--------------|----------------------|------------------|
| AC-2 | Access Control | Account Management | IAM roles + automated lifecycle | `evidence/screenshots/iam-roles.png` |
| AC-6 | Access Control | Least Privilege | Scoped policies + permission boundaries | `evidence/screenshots/iam-policy.png` |
| AU-2 | Audit | Event Logging | CloudTrail org trail enabled | `evidence/screenshots/cloudtrail.png` |
| AU-6 | Audit | Audit Review | CloudWatch alarms + log insights queries | `evidence/validation-notes.md` |
| SC-7 | Sys & Comm | Boundary Protection | Private subnets + restricted SGs + NACLs | `architecture/network.png` |
| SC-8 | Sys & Comm | Transmission Confidentiality | TLS 1.2 enforced via ACM | `evidence/screenshots/tls-cert.png` |
| CM-2 | Config Mgmt | Baseline Config | Terraform IaC + versioned in Git | `infra/terraform/` |
| CM-6 | Config Mgmt | Config Settings | AWS Config rules for drift detection | `evidence/screenshots/config-rules.png` |

---

## Control Status Key

| Status | Meaning |
|--------|---------|
| ✅ Implemented | Control is fully in place with evidence |
| 🔄 Partial | Control is partially implemented |
| ❌ Not Implemented | Control is not in place (document why + POA&M) |
| ↗️ Inherited | Control is inherited from AWS (CSP responsibility) |
| N/A | Control not applicable to this system |

---

## Inherited Controls (AWS Responsibility)

The following controls are wholly or partially inherited from AWS under the shared responsibility model:

| Control | Inherited From | Rationale |
|---------|--------------|-----------|
| PE-1 through PE-20 | AWS | Physical security of data centers |
| SC-20, SC-21 | AWS | DNS security |
| CP-6, CP-7 | AWS (partially) | Alternate storage/processing sites |

---

## Gaps / POA&M Items

| Finding | Control | Risk | Remediation | Target Date |
|---------|---------|------|------------|------------|
| *(describe gap)* | *(control ID)* | Low/Med/High | *(what you'll do)* | *(date)* |
