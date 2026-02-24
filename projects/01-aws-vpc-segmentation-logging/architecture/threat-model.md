# Threat Model — Project 01: VPC Segmentation

**Date**: 2026-02-24
**System**: Multi-tier AWS VPC with centralized logging

## Trust Boundaries

| Boundary | What Crosses It |
|----------|----------------|
| Internet → Public Subnet | HTTPS to ALB only |
| Public → Private App | App port from ALB SG only |
| Private App → Private Data | DB port from app SG only |

## STRIDE Analysis

| Threat | Category | Mitigation | Control |
|--------|----------|-----------|---------|
| Spoofed source IP abuses ALB | Spoofing | WAF (future); SG scoped to ALB | SC-7 |
| Log file tampered to hide activity | Tampering | CloudTrail log file validation + S3 Object Lock | AU-9 |
| Cross-tier access bypasses SG | Elevation | NACLs as secondary layer; no peering without explicit SG | AC-4, SC-7 |
| Sensitive data leaves via S3 | Info Disclosure | S3 Block Public Access; VPC endpoint for S3 | AC-4 |
| Flow logs disabled by attacker | Tampering | IAM restricts who can modify Flow Log config | AU-12 |
