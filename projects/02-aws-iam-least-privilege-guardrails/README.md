# Project 02: IAM Least Privilege Guardrails

## Overview

Implemented a comprehensive AWS IAM least-privilege architecture using role-based access control, permission boundaries, and AWS Organizations Service Control Policies (SCPs) to enforce guardrails at scale. Demonstrates identity-as-the-perimeter thinking aligned to NIST AC-2 and AC-6.

---

## Architecture

- **IAM Roles**: Function-scoped roles for each workload (no shared admin roles)
- **Permission Boundaries**: Caps maximum permissions any role can have — even if policies are misconfigured
- **SCPs**: Org-level guardrails that prevent privilege escalation, region lock, and deny dangerous actions

---

## Security Goals

| Threat | Mitigation |
|--------|-----------|
| Privilege escalation via misconfigured role | Permission boundaries cap effective permissions |
| Cross-account lateral movement | SCPs restrict AssumeRole across unauthorized accounts |
| Over-permissive wildcard policies | Policy scanner + manual review enforced |
| IAM access key exposure | Key rotation enforced; prefer IRSA/instance profiles |

---

## NIST Alignment

| Control | Title | Implementation |
|---------|-------|---------------|
| AC-2 | Account Management | IAM lifecycle: create, disable, remove with documented process |
| AC-3 | Access Enforcement | Deny-by-default IAM policies |
| AC-6 | Least Privilege | Scoped roles + permission boundaries |
| AC-6(1) | Authorize Access | No wildcard `*` actions on sensitive resources |
| IA-2 | Identification & Auth | MFA required for console and sensitive API actions |
| IA-5 | Authenticator Mgmt | Access key rotation; prefer IAM roles over keys |

---

## Implementation Notes

> 🔨 **In Progress** — Add Terraform code, IAM policy JSONs, and validation screenshots as you build.

Key files to add:
- `infra/terraform/` — IAM roles, policies, permission boundaries, SCPs
- `controls/nist-800-53-mapping.md` — From template
- `evidence/screenshots/` — Policy simulator results, IAM role configs
- `runbooks/deployment.md` — How to deploy this IAM setup safely

---

## Lessons Learned

*(Fill in after implementation)*
