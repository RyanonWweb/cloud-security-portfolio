# Project 01: AWS VPC Segmentation + Centralized Logging

## Overview

Designed and deployed a secure, multi-tier AWS VPC architecture with private/public subnet segmentation, layered network access controls, and centralized audit logging via CloudTrail and VPC Flow Logs. This project demonstrates foundational cloud network security aligned to NIST 800-53 boundary protection and audit controls.

---

## Architecture

### Components

| Component | Purpose |
|-----------|---------|
| VPC (10.0.0.0/16) | Isolated network boundary |
| Public Subnets (2 AZs) | Load balancer / bastion tier |
| Private App Subnets (2 AZs) | Application compute tier |
| Private Data Subnets (2 AZs) | Database / data storage tier |
| Internet Gateway | Outbound internet for public subnets |
| NAT Gateway | Outbound-only internet for private subnets |
| Security Groups | Stateful instance-level filtering |
| NACLs | Stateless subnet-level deny layer |
| VPC Flow Logs | Network traffic logging |
| CloudTrail | API activity logging |

### Data Flow

```
Internet → IGW → ALB (Public Subnet) → App Tier (Private) → DB Tier (Private)
                                          ↓
                               VPC Flow Logs → S3/CloudWatch
                               CloudTrail    → S3 (centralized)
```

### Trust Boundaries

- **Internet → Public tier**: Only HTTPS (443) allowed inbound via SG
- **Public → Private App**: Only application port from ALB SG
- **Private App → Private Data**: Only DB port from app SG
- **No direct internet access** from private subnets (NAT only)

---

## Security Goals

| Threat | Mitigation Applied |
|--------|-------------------|
| Unauthorized external access | SGs restrict inbound to HTTPS only; NACLs block known-bad CIDR |
| Lateral movement between tiers | SGs allow only explicit inter-tier traffic |
| Undetected API abuse | CloudTrail org trail captures all actions |
| Undetected network anomalies | VPC Flow Logs sent to CloudWatch with alerting |
| Missing audit trail | S3-based CloudTrail with log file validation + Object Lock |

---

## NIST Alignment

**RMF Steps**: Implement → Assess

| Control | Title | Implementation |
|---------|-------|---------------|
| SC-7 | Boundary Protection | VPC private subnets, SGs, NACLs, IGW restriction |
| SC-7(5) | Deny by Default | SG default deny-all inbound |
| AC-4 | Information Flow Enforcement | SG rules enforce tier-to-tier flow |
| AU-2 | Audit Events | CloudTrail + VPC Flow Logs enabled |
| AU-3 | Audit Record Content | CloudTrail includes user, time, resource, IP |
| AU-9 | Protection of Audit Info | S3 bucket with Object Lock + log file validation |
| AU-12 | Audit Generation | CloudTrail + Flow Logs cover network and API |
| CM-2 | Baseline Configuration | Terraform IaC, versioned in Git |

---

## Implementation

### Key Decisions

- **Multi-AZ** for all subnet tiers: Resilience, mirrors production best practices
- **Separate NACLs per tier**: Coarser deny layer independent of SGs
- **Centralized S3 bucket** for CloudTrail: Single audit destination, bucket policy restricts write to CloudTrail service only
- **Log file validation**: Enables detection of tampered logs (AU-9)
- **NAT Gateway (not instance)**: Managed, HA; simpler security posture

### Tradeoffs

- NAT Gateway has a cost; in a restricted-budget lab this could be replaced with NAT Instance
- No GuardDuty enabled in this project (added in Project 03)
- Flow logs retained for 90 days (configurable per compliance requirement)

---

## Validation / Evidence

| Test | Method | Result |
|------|--------|--------|
| Private instance can't reach internet directly | Attempt direct outbound; confirm NAT path only | ✅ |
| Cross-tier traffic blocked by SG | Attempt DB port from public subnet → rejected | ✅ |
| CloudTrail logging | `aws cloudtrail get-trail-status` IsLogging=true | ✅ |
| VPC Flow Logs active | Check Flow Log config in console + query in CloudWatch | ✅ |
| Log file validation | `aws cloudtrail validate-logs` no failures | ✅ |

See `evidence/validation-notes.md` and `evidence/screenshots/` for full documentation.

---

## Runbooks

- [Deployment](runbooks/deployment.md)
- [Incident Response](runbooks/incident-response.md)
- [Teardown](runbooks/teardown.md)

---

## Lessons Learned

- NACL rules are stateless — easy to forget return traffic rules, which silently breaks connectivity
- CloudTrail has ~15-minute delivery latency to S3; plan IR workflows accordingly
- S3 bucket policy for CloudTrail must allow the `cloudtrail.amazonaws.com` service principal explicitly
