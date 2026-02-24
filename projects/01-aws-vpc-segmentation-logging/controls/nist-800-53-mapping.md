# Control Mapping — Project 01: VPC Segmentation + Logging

**Impact Level**: Moderate
**Date**: 2026-02-24

| Control ID | Title | Status | Implementation | Evidence |
|-----------|-------|--------|---------------|---------|
| SC-7 | Boundary Protection | ✅ | VPC with private subnets, SGs, NACLs restrict all cross-tier traffic | `architecture/network.png` |
| SC-7(5) | Deny by Default | ✅ | Default SG deny-all inbound; explicit allows only | `evidence/screenshots/sg-rules.png` |
| AC-4 | Information Flow Enforcement | ✅ | SG rules enforce tier isolation; no cross-tier bypass possible | `architecture/network.png` |
| AU-2 | Audit Events | ✅ | CloudTrail org trail + VPC Flow Logs enabled | `evidence/screenshots/cloudtrail.png` |
| AU-3 | Audit Record Content | ✅ | CloudTrail records: who, what, when, where, source IP | `evidence/validation-notes.md` |
| AU-9 | Protection of Audit Info | ✅ | S3 with Object Lock + log file validation enabled | `evidence/screenshots/s3-bucket-policy.png` |
| AU-12 | Audit Record Generation | ✅ | CloudTrail all-regions + VPC Flow Logs all subnets | `evidence/screenshots/cloudtrail.png` |
| CM-2 | Baseline Configuration | ✅ | Terraform IaC, version-controlled in Git | `infra/terraform/` |
| IR-4 | Incident Handling | 🔄 | Runbook drafted; no automated IR workflow yet | `runbooks/incident-response.md` |
| PE-1..PE-20 | Physical Security | ↗️ | Inherited from AWS | AWS Shared Responsibility |
