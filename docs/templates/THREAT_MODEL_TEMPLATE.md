# Threat Model — <System Name>

**Date**: *(date)*
**Version**: 1.0
**Author**: *(name)*

---

## System Description

Brief description of what this system does and what data it handles.

---

## Architecture Overview

*(Embed or link diagram here — `architecture/dataflow.png`)*

---

## Trust Boundaries

| Boundary | Description | What Crosses It |
|----------|-------------|----------------|
| Internet → Public Subnet | Public-facing entry | HTTPS requests, WAF-filtered |
| Public → Private Subnet | App/DB tier separation | Internal API calls only |
| Account A → Account B | Cross-account access | Specific role assumption only |

---

## Assets / What We're Protecting

| Asset | Classification | Location |
|-------|---------------|----------|
| Customer PII | High sensitivity | RDS (encrypted at rest) |
| Application secrets | High | Secrets Manager |
| Audit logs | Moderate | S3 + CloudTrail |

---

## Threat Actors

| Threat Actor | Motivation | Capability |
|-------------|-----------|-----------|
| External attacker | Data theft, disruption | Medium |
| Malicious insider | Financial, espionage | High (has access) |
| Compromised third-party | Supply chain | Medium |

---

## STRIDE Analysis

| Threat | S/T/R/I/D/E | Description | Mitigation | Control |
|--------|-------------|-------------|-----------|---------|
| Credential theft | Spoofing | Stolen IAM keys used to impersonate | MFA + key rotation + CloudTrail | IA-5, AU-2 |
| Privilege escalation | Elevation | Attacker gains admin via misconfigured role | Permission boundaries + GuardDuty | AC-6, IR-5 |
| Data exfiltration | Information | S3 data copied externally | S3 Block Public Access + VPC endpoints | AC-4, SC-7 |
| Log tampering | Tampering | Attacker covers tracks by modifying logs | CloudTrail log file validation + S3 Object Lock | AU-9 |
| Lateral movement | Lateral | Compromised instance moves within VPC | SG rules restrict east-west traffic | SC-7, AC-4 |
| DoS attack | Denial of Service | Overwhelm public endpoints | WAF rate limiting + Shield | SC-5 |

*(S=Spoofing, T=Tampering, R=Repudiation, I=Information Disclosure, D=Denial of Service, E=Elevation of Privilege)*

---

## Risk Register

| ID | Threat | Likelihood | Impact | Risk Level | Mitigation |
|----|--------|-----------|--------|-----------|-----------|
| R-01 | External breach via public endpoint | Medium | High | **High** | WAF + SGs + CloudTrail alerting |
| R-02 | IAM key compromise | Medium | High | **High** | MFA + GuardDuty anomaly detection |
| R-03 | Misconfigured S3 bucket | Low | High | **Medium** | Config rule + periodic review |

---

## Residual Risk Statement

> After applying the controls listed above, the remaining risk is assessed as **[Low / Medium / High]** and is accepted by *(role/name)* as of *(date)*.
