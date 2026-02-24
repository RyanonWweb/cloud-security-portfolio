# NIST 800-53 Controls Mapped

> Cross-reference of NIST 800-53 Rev 5 controls applied across portfolio projects.

| Control | Title | Project 01 | Project 02 | Project 03 | Project 04 | Project 05 |
|---------|-------|-----------|-----------|-----------|-----------|-----------|
| AC-2 | Account Management | — | ✅ | — | — | ✅ |
| AC-3 | Access Enforcement | — | ✅ | — | — | ✅ |
| AC-4 | Information Flow | ✅ | — | — | — | ✅ |
| AC-6 | Least Privilege | — | ✅ | — | — | ✅ |
| AU-2 | Audit Events | ✅ | — | ✅ | — | ✅ |
| AU-3 | Audit Content | ✅ | — | ✅ | — | — |
| AU-6 | Audit Review | — | — | ✅ | — | ✅ |
| AU-9 | Protect Audit Info | ✅ | — | — | — | — |
| AU-12 | Audit Generation | ✅ | — | ✅ | — | — |
| CA-7 | Continuous Monitoring | — | — | ✅ | — | — |
| CM-2 | Baseline Config | ✅ | ✅ | — | — | ✅ |
| CM-6 | Config Settings | — | ✅ | ✅ | — | — |
| IA-2 | Identification & Auth | — | ✅ | — | — | — |
| IA-5 | Authenticator Mgmt | — | ✅ | — | ✅ | — |
| IR-4 | Incident Handling | ✅ | — | — | — | — |
| IR-5 | Incident Monitoring | — | — | ✅ | — | — |
| RA-5 | Vulnerability Scanning | — | — | ✅ | ✅ | ✅ |
| SA-9 | External Services | — | — | — | ✅ | — |
| SC-5 | DoS Protection | — | — | — | ✅ | — |
| SC-7 | Boundary Protection | ✅ | — | — | ✅ | ✅ |
| SC-8 | Transmission Confidentiality | — | — | — | ✅ | — |
| SC-12 | Key Management | ✅ | — | — | ✅ | — |
| SC-28 | Protection at Rest | — | — | — | ✅ | — |
| SI-2 | Flaw Remediation | — | — | — | ✅ | — |
| SI-4 | System Monitoring | — | — | ✅ | — | ✅ |
| SI-10 | Input Validation | — | — | — | ✅ | — |

---

## Control Family Coverage Summary

| Family | Controls Covered | Depth |
|--------|----------------|-------|
| **AC** Access Control | AC-2, 3, 4, 6 | IAM + SG/NACL flow enforcement |
| **AU** Audit | AU-2, 3, 6, 9, 12 | End-to-end audit pipeline |
| **CM** Config Mgmt | CM-2, 6 | IaC + Config Rules |
| **IR** Incident Response | IR-4, 5 | Runbooks + GuardDuty |
| **SC** Sys/Comms | SC-5, 7, 8, 12, 28 | TLS + VPC + encryption |
| **SI** Sys Integrity | SI-2, 4, 10 | WAF + monitoring + patching |
