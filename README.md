# Cloud Security Portfolio (AWS + NIST/RMF)

[![Security Engineering](https://img.shields.io/badge/focus-Cloud%20Security-blue?style=flat-square)](/)
[![AWS](https://img.shields.io/badge/platform-AWS-orange?style=flat-square&logo=amazon-aws)](/)
[![NIST](https://img.shields.io/badge/framework-NIST%20800--53-green?style=flat-square)](/)
[![Security+](https://img.shields.io/badge/cert-CompTIA%20Security%2B-red?style=flat-square)](/)

## About

I'm a defensive security practitioner focused on hypothesis-driven threat hunting, cloud governance, and NIST-aligned control implementation. This portfolio documents hands-on lab work across AWS security architecture, detection engineering, and RMF compliance — built to reflect operational rigor, not just tool familiarity.

> 🔎 I also run **[Recon Hygiene](https://reconhygiene.com)** — a defensive security platform documenting threat hunt reports, exposure analysis, MITRE ATT&CK technique mapping, and detection methodology.

---

## What This Repo Is

Hands-on cloud security projects designed to demonstrate **practical engineering skill** and **NIST-aligned security thinking**. Each project includes architecture diagrams, infrastructure-as-code, NIST 800-53 control mappings, validation evidence, and operational runbooks.

This portfolio targets roles in **cloud security engineering, DevSecOps, and government tech (FedRAMP/FISMA/RMF)** lanes.

---

## Highlights

| Area | What I Built |
|------|-------------|
| 🔒 Network Security | Secure VPC segmentation with layered logging |
| 🆔 Identity | IAM least privilege with SCPs and permission boundaries |
| 📊 Logging & Detection | Centralized CloudTrail/CloudWatch SIEM-lite pipeline |
| 🌐 App Security | Web app hardening with WAF, Secrets Manager, TLS |
| 📋 GRC / Documentation | RMF mini ATO package with SSP-style artifacts |
| 🎓 Credentials | CompTIA Security+ · Google Cybersecurity Professional Certificate |

---

## How to Navigate

```
/projects       → Build artifacts, architecture, controls, evidence
/docs/nist      → Interview-ready NIST notes and cheatsheets
/docs/templates → Reusable templates for every project type
/skills-matrix  → Skills ↔ services ↔ controls cross-reference
```

---

## Projects

| # | Project | Key Skills |
|---|---------|------------|
| 1 | [AWS VPC Segmentation + Centralized Logging](projects/01-aws-vpc-segmentation-logging/) | Networking, VPC Flow Logs, CloudTrail, SC-7, AU-2 |
| 2 | [IAM Least Privilege Guardrails](projects/02-aws-iam-least-privilege-guardrails/) | IAM, SCPs, Permission Boundaries, AC-2, AC-6 |
| 3 | [Centralized Logging / SIEM-lite Pipeline](projects/03-centralized-logging-siem-pipeline/) | CloudWatch, Kinesis, Athena, AU-6, SI-4 |
| 4 | [Secure Web App + WAF + Secrets](projects/04-secure-web-app-waf-secrets/) | WAF, ACM, Secrets Manager, SC-8, SA-9 |
| 5 | [RMF Mini ATO Package](projects/05-rmf-mini-ato-package-sample/) | SSP, Risk Register, POA&M, CA-2, RA-3 |

---

## Tools Used

`AWS` `Terraform` `CloudFormation` `Linux` `Python` `GitHub Actions`
`CloudTrail` `CloudWatch` `GuardDuty` `Config` `Security Hub` `WAF`

---

## Skills Matrix

> See [`/skills-matrix`](skills-matrix/) for a full cross-reference of AWS services, NIST controls, and project coverage.

---

## Contact

- 🔗 LinkedIn: [ryan-thompson-08a254355](https://www.linkedin.com/in/ryan-thompson-08a254355/)
- 🌐 Recon Hygiene: [reconhygiene.com](https://reconhygiene.com)
