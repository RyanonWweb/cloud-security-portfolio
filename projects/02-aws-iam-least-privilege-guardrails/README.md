# Project 02: IAM Least Privilege Guardrails

## Overview

Demonstrates how to enforce least-privilege access across an AWS environment using a layered identity control model: fine-grained IAM policies, permission boundaries that cap maximum effective permissions, and Service Control Policies (SCPs) that enforce hard guardrails at the organization level.

This project targets the identity and access control layer — one of the highest-value attack surfaces in any cloud environment.

---

## Architecture

```
AWS Organizations
└── Management Account
    └── SCP: Deny unapproved regions / deny root usage / deny disabling CloudTrail
        └── Member Account (Workload)
            └── IAM Role: app-execution-role
                ├── Attached Policy: minimum permissions for defined task
                └── Permission Boundary: maximum effective permission cap
                    (role can never exceed boundary even if policy is over-scoped)
```

**Key principle**: Even if an IAM policy grants broad access, the permission boundary limits what can actually be exercised. SCPs provide an additional hard stop at the organization level.

---

## Security Goals

| Threat | Control |
|--------|---------|
| Over-privileged roles / lateral movement | Permission boundaries cap maximum effective permissions |
| Accidental or malicious privilege escalation | IAM policy conditions + deny escalation actions |
| Region sprawl / uncontrolled resource creation | SCP: deny actions outside approved regions |
| Root account misuse | SCP: deny root API calls except account recovery |
| CloudTrail tampering | SCP: deny `cloudtrail:StopLogging`, `cloudtrail:DeleteTrail` |

---

## NIST Alignment

| Control | Title | Implementation |
|---------|-------|----------------|
| AC-2 | Account Management | IAM roles only (no shared credentials); role lifecycle documented |
| AC-3 | Access Enforcement | Policies enforce least-privilege access to specific resources |
| AC-6 | Least Privilege | Permission boundaries enforce minimum necessary access |
| AC-6(9) | Log Use of Privileged Functions | CloudTrail captures all IAM and STS API calls |
| CM-7 | Least Functionality | SCPs deny actions outside approved service/region scope |
| IA-2 | Identification & Authentication | IAM roles used for all compute identity; no long-term keys on EC2 |

---

## Key Artifacts

| File | Purpose |
|------|---------|
| `policies/app-execution-policy.json` | Minimum IAM policy for a sample application role |
| `policies/permission-boundary.json` | Permission boundary policy document |
| `policies/scp-guardrails.json` | SCP denying root usage, region violations, CloudTrail tampering |
| `controls/nist-800-53-mapping.md` | Full control implementation statements |
| `evidence/` | IAM Access Analyzer findings, policy simulation screenshots |

---

## Implementation Notes

> 🔨 **In Progress** — Policies and control documentation in development.

Build sequence:
1. Define the target application task and minimum required permissions
2. Write the lean IAM policy (resource-specific ARNs, condition keys)
3. Create the permission boundary (broader than the policy, but bounded)
4. Attach the boundary to the role before deploying
5. Author the SCP with deny statements for common abuse patterns
6. Validate with IAM Access Analyzer and Policy Simulator

---

## Lessons Learned

- Permission boundaries are often misunderstood — they do **not** grant permissions, they only constrain what attached policies can exercise
- SCPs cannot be used to grant permissions; they only restrict what accounts/principals are allowed to do
- IAM Access Analyzer is the fastest way to confirm that resource policies don't create unintended cross-account exposure

---

## References

- [NIST SP 800-53 Rev 5 — AC-6](https://csrc.nist.gov/publications/detail/sp/800-53/rev-5/final)
- [AWS IAM Permission Boundaries](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
- [AWS Service Control Policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps.html)
