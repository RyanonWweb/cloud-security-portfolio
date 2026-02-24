# NIST 800-171 Quick Notes

> SP 800-171 Rev 2 — Protecting Controlled Unclassified Information (CUI) in Nonfederal Systems

## What Is 800-171?

- Applies to **contractors and nonfederal organizations** handling **CUI** (Controlled Unclassified Information)
- 110 security requirements across 14 families
- Required by **DFARS** for DoD contractors — noncompliance can lose DoD contracts
- Feeds into **CMMC** (Cybersecurity Maturity Model Certification)

## Relationship to 800-53

| Aspect | 800-53 | 800-171 |
|--------|--------|---------|
| **Audience** | Federal agencies | Contractors / nonfed |
| **Scope** | All federal info systems | CUI-handling systems only |
| **Control count** | ~370 (High baseline) | 110 requirements |
| **Format** | Controls | Requirements (derived from 800-53 Moderate) |
| **Compliance driver** | FISMA | DFARS / CMMC |

> **Key insight**: 800-171 requirements are a **subset of 800-53 Moderate**. If you know 800-53 Moderate, you know 800-171.

---

## 14 Requirement Families

| ID | Family | Key Requirement Examples |
|----|--------|------------------------|
| 3.1 | Access Control | Limit system access to authorized users; enforce least privilege |
| 3.2 | Awareness & Training | Train personnel on CUI handling |
| 3.3 | Audit & Accountability | Create and protect audit logs |
| 3.4 | Configuration Mgmt | Establish baseline configs; track changes |
| 3.5 | Identification & Auth | Authenticate users with MFA; manage credentials |
| 3.6 | Incident Response | Establish incident response capability |
| 3.7 | Maintenance | Perform maintenance securely |
| 3.8 | Media Protection | Sanitize before disposal; control removable media |
| 3.9 | Personnel Security | Screen individuals; terminate access on separation |
| 3.10 | Physical Protection | Limit physical access to CUI systems |
| 3.11 | Risk Assessment | Periodically assess risk |
| 3.12 | Security Assessment | Periodically assess controls; create POA&M |
| 3.13 | System & Comms Protection | Implement network segmentation; encrypt CUI in transit and at rest |
| 3.14 | System & Info Integrity | Patch; monitor for attacks; use anti-malware |

---

## CMMC Levels (v2.0)

| Level | Name | Requirements | Target |
|-------|------|-------------|--------|
| 1 | Foundational | 17 practices (FAR basic safeguarding) | All DoD contractors |
| 2 | Advanced | 110 practices (all of 800-171) | Contractors handling CUI |
| 3 | Expert | 110 + select 800-172 | Critical programs |

---

## System Security Plan (SSP) for 800-171

800-171 requires a **basic SSP** describing:
- System boundaries and environment
- How each of the 110 requirements is met
- Any requirements not yet met, with a POA&M

> **Interview phrase**: "800-171 is 800-53 Moderate distilled to the 110 requirements most relevant to CUI protection. CMMC is the third-party verification that those requirements are actually implemented."
