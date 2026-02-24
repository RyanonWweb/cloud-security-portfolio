# System Description — Portfolio Demo Cloud System (PDCS)

> ⚠️ **Note**: This is a fictional sample created for portfolio/demonstration purposes. All system names, data, and personnel are simulated. This does not represent an actual authorized system.

---

## 1. System Identification

| Field | Value |
|-------|-------|
| System Name | Portfolio Demo Cloud System (PDCS) |
| System Abbreviation | PDCS |
| System Owner | [Sample: J. Smith, IT Director] |
| ISSO | Ryan V. Thompson (sample) |
| Authorizing Official | [Sample: Agency AO] |
| System Type | Major Application |
| Operating Environment | AWS (simulated GovCloud: us-gov-east-1) |
| System Status | Development / Pre-Authorization |

---

## 2. System Purpose and Description

The Portfolio Demo Cloud System (PDCS) is a web-facing application that allows authenticated agency users to submit, track, and retrieve records associated with internal program workflows. The system consists of a frontend web tier, a backend API layer, and a relational database — all hosted on AWS.

The system is accessed exclusively by agency staff via PIV card-based authentication through a federal identity provider (simulated).

---

## 3. System Boundary

The PDCS authorization boundary includes:

| Component | Location | Description |
|-----------|----------|-------------|
| Web Application | AWS EC2 / ECS | Frontend and API application tier |
| Application Load Balancer | AWS ALB | TLS termination; WAF attached |
| Relational Database | AWS RDS (private subnet) | Record storage; encrypted at rest |
| S3 Buckets | AWS S3 | Document storage; audit log archive |
| IAM Roles & Policies | AWS IAM | Identity and access control |
| CloudTrail | AWS (all regions) | API audit logging |
| CloudWatch | AWS | Log aggregation and monitoring |
| AWS WAF | AWS | Application-layer perimeter filtering |
| Secrets Manager | AWS | Database credentials; API keys |
| KMS | AWS | Envelope encryption for data at rest |

**Excluded from boundary**: End-user workstations, agency network infrastructure, identity provider (PIV/IdP), AWS infrastructure layer (shared responsibility model).

---

## 4. Data Types and FIPS 199 Categorization

| Information Type | Confidentiality | Integrity | Availability |
|-----------------|----------------|-----------|-------------|
| Internal Agency Program Records | Moderate | Moderate | Low |
| System Audit Logs | Low | High | Low |
| User Account Information | Moderate | Moderate | Low |

### Overall System Categorization (FIPS 199 High-Water Mark)

> **Moderate** (C: Moderate / I: Moderate / A: Low)

This categorization drives selection of the NIST 800-53 Moderate baseline.

---

## 5. User Roles

| Role | Access Level | Authentication |
|------|-------------|----------------|
| Standard User | Read/submit program records | PIV + MFA |
| Program Manager | Read/approve/export records | PIV + MFA |
| System Administrator | Infrastructure management | PIV + MFA + PAM session |
| ISSO | Audit log review; compliance monitoring | PIV + MFA |

---

## 6. Interconnections

| Connected System | Direction | Data Exchanged | Agreement |
|-----------------|-----------|----------------|-----------|
| Agency Identity Provider (IdP) | Inbound auth tokens | User identity assertion | ISA (simulated) |
| Agency Email System | Outbound notifications | System-generated alerts | ISA (simulated) |

---

## 7. Laws, Regulations, and Policies Applicable

- Federal Information Security Modernization Act (FISMA)
- OMB Circular A-130
- NIST SP 800-37 Rev 2 (RMF)
- NIST SP 800-53 Rev 5 (Security Controls)
- FIPS 199 (Categorization)
- FIPS 200 (Minimum Security Requirements)
