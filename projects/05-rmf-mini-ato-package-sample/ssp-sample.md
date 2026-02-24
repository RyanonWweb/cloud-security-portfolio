# System Security Plan (SSP) — Sample

**System**: Portfolio Demo Cloud System (PDCS)
**Baseline**: NIST 800-53 Rev 5 — Moderate
**Date**: 2026-02-24
**Status**: Sample / Portfolio Demonstration

> ⚠️ **Note**: This is a fictional SSP created for portfolio/demonstration purposes. Control implementation statements are illustrative of the format and depth required in a real SSP. No actual system data is represented.

---

## How to Read This Document

Each entry includes:
- **Control ID & Title**
- **Implementation Status**: Implemented / Planned / Not Applicable
- **Implementation Statement**: How the control is satisfied in this system
- **Responsible Role**: Who owns the implementation

---

## Control Implementation Statements

---

### AC-2 — Account Management

**Status**: Implemented

**Implementation**: PDCS user accounts are managed through the agency identity provider. IAM roles within the AWS environment are created and governed by the ISSO in coordination with the system owner. Role assignments follow documented standard operating procedures:
- All accounts require formal access request and approval
- Shared/group accounts are prohibited
- Inactive accounts are disabled after 30 days; terminated after 90 days
- IAM Access Analyzer is used quarterly to identify unused roles and access keys

**Responsible Role**: ISSO / System Administrator

---

### AC-6 — Least Privilege

**Status**: Implemented

**Implementation**: AWS IAM roles are scoped to the minimum permissions required for each function (application execution role, read-only audit role, administrator role). Permission boundaries are attached to all non-administrator roles to cap maximum effective permissions regardless of attached policy changes. SCPs at the organization level deny actions outside the approved service and region set.

**Responsible Role**: System Administrator / ISSO

---

### AU-2 — Event Logging

**Status**: Implemented

**Implementation**: AWS CloudTrail is enabled in all regions and logs all management and data events for the PDCS account. VPC Flow Logs are enabled on all VPCs and sent to a dedicated CloudWatch Log Group. Logged event types include: API calls, console sign-in, role assumption, resource creation/deletion, data access on S3.

**Responsible Role**: System Administrator

---

### AU-6 — Audit Record Review, Analysis, and Reporting

**Status**: Implemented

**Implementation**: CloudWatch Log Insights is used for routine log review. Athena queries over the S3 log archive support ad hoc investigation. CloudWatch Alarms trigger SNS notifications for the following events: root login, console sign-in without MFA, IAM policy changes, CloudTrail tampering attempts, security group changes. The ISSO reviews alarm logs weekly.

**Responsible Role**: ISSO

---

### AU-9 — Protection of Audit Information

**Status**: Implemented

**Implementation**: CloudTrail logs are delivered to a dedicated S3 bucket with: S3 Object Lock (WORM) enabled for 365 days, SSE-KMS encryption, versioning enabled, MFA delete required, and a bucket policy denying deletion by any principal except the designated break-glass role. Cross-region replication is planned for the production environment.

**Responsible Role**: System Administrator

---

### CA-7 — Continuous Monitoring

**Status**: Implemented

**Implementation**: Amazon GuardDuty is enabled and produces findings that flow to AWS Security Hub for centralized aggregation. Security Hub runs AWS Foundational Security Best Practices checks on a continuous basis. CloudWatch Alarms provide real-time alerting on defined event patterns. The ISSO reviews Security Hub findings weekly and GuardDuty findings are triaged within 72 hours.

**Responsible Role**: ISSO

---

### CM-6 — Configuration Settings

**Status**: Implemented

**Implementation**: AWS Config is enabled and records configuration changes for all in-scope resource types. Managed Config Rules enforce: no public S3 buckets, all EBS volumes encrypted, CloudTrail enabled, MFA on root account, no security groups open to 0.0.0.0/0 on port 22/3389. Non-compliant resources trigger SNS notifications to the ISSO.

**Responsible Role**: System Administrator / ISSO

---

### IA-5 — Authenticator Management

**Status**: Implemented

**Implementation**: No long-term IAM access keys are issued to EC2 instances or application code. All application credentials (database passwords, API keys) are stored in AWS Secrets Manager with automatic rotation enabled (30-day rotation window). IAM roles are used for all compute identity via EC2 instance profiles and ECS task roles.

**Responsible Role**: System Administrator

---

### SC-7 — Boundary Protection

**Status**: Implemented

**Implementation**: PDCS uses a multi-tier VPC architecture: public subnet (ALB/WAF only), private application subnet (EC2/ECS), and private data subnet (RDS). Security groups enforce least-privilege ingress/egress at the instance level. NACLs provide stateless subnet-level filtering. Internet access from private subnets is denied; outbound traffic for package updates routes through a managed NAT Gateway.

**Responsible Role**: System Administrator

---

### SC-8 — Transmission Confidentiality and Integrity

**Status**: Implemented

**Implementation**: All external traffic to PDCS is encrypted in transit using TLS 1.2 or higher enforced at the ALB. ACM-issued certificates are used (no self-signed certificates). HTTP traffic is redirected to HTTPS at the ALB listener. Internal service-to-service traffic within the VPC uses TLS where supported. TLS policy enforces forward secrecy cipher suites.

**Responsible Role**: System Administrator

---

### SI-4 — System Monitoring

**Status**: Implemented

**Implementation**: CloudWatch Alarms monitor for anomalous API behavior, authentication failures, and configuration changes. GuardDuty provides behavioral threat detection using ML-based analysis of CloudTrail and VPC Flow Log data. Security Hub aggregates findings. All alerts are routed to the ISSO via SNS. Alarm thresholds are reviewed quarterly.

**Responsible Role**: ISSO / System Administrator
