# NIST RMF Cheatsheet

## The Six RMF Steps

| Step | Name | Key Question | Primary NIST Doc |
|------|------|-------------|-----------------|
| 1 | **Categorize** | What is the system and how sensitive is its data? | FIPS 199, SP 800-60 |
| 2 | **Select** | Which controls apply? | SP 800-53 |
| 3 | **Implement** | Are controls actually in place? | SP 800-53A |
| 4 | **Assess** | Do controls work as intended? | SP 800-53A |
| 5 | **Authorize** | Is residual risk acceptable? | SP 800-37 |
| 6 | **Monitor** | Is risk posture changing? | SP 800-137 |

---

## Impact Levels (FIPS 199)

| Level | Definition | Example |
|-------|-----------|---------|
| **Low** | Limited adverse effect | Public-facing informational site |
| **Moderate** | Serious adverse effect | Most federal systems (default assumption) |
| **High** | Severe or catastrophic effect | National security, financial systems |

> **Rule of thumb in interviews**: "Most systems I'd work with are Moderate, which drives control baseline selection from 800-53."

---

## Key RMF Artifacts

| Artifact | Step | What It Is |
|----------|------|-----------|
| System Security Plan (SSP) | Implement | Full system description + per-control statements |
| Security Assessment Report (SAR) | Assess | Assessor's findings and gaps |
| Plan of Action & Milestones (POA&M) | Assess | Open findings + remediation plan |
| Authorization to Operate (ATO) | Authorize | Official acceptance of residual risk |
| Continuous Monitoring Plan | Monitor | How ongoing monitoring is performed |

---

## Control Families Quick Reference (800-53 Rev 5)

| ID | Family | Key in Cloud Context |
|----|--------|---------------------|
| AC | Access Control | IAM, SCP, permission boundaries |
| AT | Awareness & Training | Security training programs |
| AU | Audit & Accountability | CloudTrail, CloudWatch Logs |
| CA | Assessment & Authorization | ATO process, pen testing |
| CM | Configuration Mgmt | IaC, Config Rules, drift detection |
| CP | Contingency Planning | Backup, DR, multi-region |
| IA | Identification & Authentication | MFA, SSO, credential mgmt |
| IR | Incident Response | Runbooks, GuardDuty, SIEM |
| MA | Maintenance | Patch management |
| MP | Media Protection | S3 encryption, EBS encryption |
| PE | Physical & Environmental | AWS handles (shared responsibility) |
| PL | Planning | SSP, security architecture |
| PS | Personnel Security | Separation of duties |
| RA | Risk Assessment | Threat modeling, risk register |
| SA | System & Services Acquisition | Secure SDLC, vendor management |
| SC | System & Communications Protection | TLS, VPC, SGs, NACLs |
| SI | System & Information Integrity | WAF, patch, integrity monitoring |
| SR | Supply Chain Risk Mgmt | Vendor vetting |

---

## Interview Phrasing

> "RMF is a risk management process, not a checkbox exercise. The goal is to understand system risk, select proportional controls, verify they work, get authorization from an AO, and monitor continuously so the risk posture doesn't quietly drift."
