# NIST / Cloud Security Glossary

## Core Terms

| Term | Definition |
|------|-----------|
| **AO** | Authorizing Official — the senior official who accepts residual risk and issues an ATO |
| **ATO** | Authorization to Operate — formal decision that risk is acceptable |
| **ISSO** | Information System Security Officer — day-to-day security responsibility for a system |
| **ISSM** | Information System Security Manager — manages ISSOs across an org |
| **CUI** | Controlled Unclassified Information — sensitive but unclassified federal information |
| **FedRAMP** | Federal Risk and Authorization Management Program — cloud service provider authorization |
| **FISMA** | Federal Information Security Management Act — law driving RMF for federal agencies |
| **DFARS** | Defense Federal Acquisition Regulation Supplement — requires 800-171 for DoD contractors |
| **CMMC** | Cybersecurity Maturity Model Certification — DoD contractor cybersecurity verification |

---

## NIST Publications

| Publication | What It Covers |
|------------|---------------|
| **FIPS 199** | Standards for categorizing information and systems (Low/Moderate/High) |
| **FIPS 200** | Minimum security requirements (points to 800-53 for specifics) |
| **SP 800-37** | RMF — the six-step process |
| **SP 800-53** | Security and privacy controls catalog |
| **SP 800-53A** | Assessment procedures for 800-53 controls |
| **SP 800-53B** | Control baselines (Low/Moderate/High) |
| **SP 800-60** | Guide for mapping data types to impact levels |
| **SP 800-61** | Computer Security Incident Handling Guide |
| **SP 800-92** | Log Management Guide |
| **SP 800-115** | Technical Guide to Information Security Testing/Assessment |
| **SP 800-137** | Continuous Monitoring |
| **SP 800-171** | Protecting CUI in nonfederal systems |

---

## AWS-to-Control Mapping Quick Reference

| AWS Service | Primary NIST Control(s) |
|-------------|------------------------|
| IAM | AC-2, AC-3, AC-6, IA-2, IA-5 |
| CloudTrail | AU-2, AU-3, AU-12 |
| CloudWatch | AU-6, SI-4 |
| VPC / SGs / NACLs | SC-7, AC-4 |
| KMS | SC-12, SC-28 |
| AWS Config | CM-2, CM-6, CM-8 |
| Security Hub | CA-7, RA-5 |
| GuardDuty | IR-5, SI-3, SI-4 |
| WAF | SI-10, SC-5 |
| Secrets Manager | IA-5, SC-12 |
| ACM (TLS) | SC-8, SC-17 |
| S3 (encrypted) | MP-5, SC-28 |
| Inspector | RA-5, SI-2 |
| Shield | SC-5 |

---

## Common Abbreviations

| Abbrev | Meaning |
|--------|---------|
| POA&M | Plan of Action and Milestones |
| SAR | Security Assessment Report |
| SSP | System Security Plan |
| SAP | Security Assessment Plan |
| CONMON | Continuous Monitoring |
| IR | Incident Response |
| IaC | Infrastructure as Code |
| SIEM | Security Information and Event Management |
| SOAR | Security Orchestration, Automation, and Response |
| TTP | Tactics, Techniques, and Procedures |
| CVE | Common Vulnerabilities and Exposures |
| CVSS | Common Vulnerability Scoring System |
