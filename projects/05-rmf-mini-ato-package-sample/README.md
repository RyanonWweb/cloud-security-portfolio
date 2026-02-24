# Project 05: RMF Mini ATO Package (Sample)

## Overview

A demonstration of RMF authorization documentation artifacts for a sample cloud-hosted system. This package simulates the documentation an ISSO or security engineer would produce during the Implement and Assess phases of the RMF for a Moderate-impact system hosted on AWS. All content is fictional / sample data.

> ⚠️ **Note**: This is a sample documentation package for portfolio purposes only. It is not an actual ATO from any federal agency.

---

## Included Artifacts

| Document | Purpose | RMF Step |
|---------|---------|---------|
| [`system-description.md`](system-description.md) | Define system scope, boundary, data types | Categorize |
| [`ssp-sample.md`](ssp-sample.md) | System Security Plan — per-control implementation statements | Implement |
| [`risk-register.md`](risk-register.md) | Identified risks and treatment decisions | Select / Assess |
| [`poam-sample.md`](poam-sample.md) | Plan of Action & Milestones — open findings | Assess |
| [`controls/nist-800-53-mapping.md`](controls/nist-800-53-mapping.md) | Full control mapping table | Implement |

---

## System Summary (Sample)

- **System Name**: Portfolio Demo Cloud System (PDCS)
- **Categorization (FIPS 199)**: Moderate (Confidentiality: Moderate, Integrity: Moderate, Availability: Low)
- **Hosting**: AWS GovCloud (us-gov-east-1) [simulated]
- **AO**: [Sample AO name]
- **ISSO**: [Your name]

---

## NIST Alignment

This package covers the following RMF steps:

| Step | Artifact | Status |
|------|---------|--------|
| 1. Categorize | `system-description.md` | ✅ Sample complete |
| 2. Select | `controls/nist-800-53-mapping.md` | ✅ Moderate baseline selected |
| 3. Implement | `ssp-sample.md` | ✅ Implementation statements written |
| 4. Assess | `poam-sample.md`, `risk-register.md` | ✅ Gaps documented |
| 5. Authorize | *(would require AO review — not demonstrated)* | — |
| 6. Monitor | *(see Project 03 for monitoring setup)* | — |

---

## Why This Matters

> "RMF is a living process, not a one-time event. This package shows I understand not just the technical controls, but the documentation and governance layer that lets an organization understand and accept risk."

---

## Key Files to Add During Build

- `system-description.md` — System boundary, data types, user roles
- `ssp-sample.md` — Per-control implementation statements for 10-15 controls
- `risk-register.md` — 5-10 sample risk entries with likelihood/impact
- `poam-sample.md` — 3-5 sample POA&M entries with target remediation dates
