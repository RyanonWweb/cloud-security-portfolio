# AWS Services Mapped

> Cross-reference of AWS services used across all portfolio projects, their security function, and the NIST 800-53 control(s) they support.

| AWS Service | Security Function | Controls Supported | Projects |
|-------------|------------------|-------------------|---------|
| **VPC** | Network isolation | SC-7, AC-4 | 01, 04 |
| **Security Groups** | Instance-level stateful filtering | SC-7 | 01, 04 |
| **NACLs** | Subnet-level stateless filtering | SC-7 | 01 |
| **VPC Flow Logs** | Network traffic auditing | AU-2, AU-12 | 01, 03 |
| **CloudTrail** | API audit logging (who did what) | AU-2, AU-3, AU-12 | 01, 02, 03, 04 |
| **CloudWatch Logs** | Log aggregation and querying | AU-6, SI-4 | 01, 03 |
| **CloudWatch Alarms** | Automated detection / alerting | AU-6, SI-4 | 03 |
| **IAM Roles** | Identity and access management | AC-2, AC-3, AC-6 | 02 |
| **IAM Permission Boundaries** | Maximum effective permission cap | AC-6 | 02 |
| **AWS Organizations SCPs** | Guardrails across all accounts | AC-6, CM-7 | 02 |
| **KMS** | Key management + encryption | SC-12, SC-28 | 01, 04 |
| **S3** | Secure log storage | AU-9, MP-5 | 01, 03 |
| **AWS Config** | Configuration compliance | CM-2, CM-6, CM-8 | 02, 03 |
| **GuardDuty** | Threat detection | IR-5, SI-3, SI-4 | 03 |
| **Security Hub** | Aggregated security findings | CA-7, RA-5 | 03 |
| **WAF** | Web application protection | SI-10, SC-5 | 04 |
| **ACM** | TLS certificate management | SC-8, SC-17 | 04 |
| **Secrets Manager** | Credential management + rotation | IA-5, SC-12 | 04 |
| **Inspector** | Vulnerability scanning | RA-5, SI-2 | 04 |
| **SNS** | Alert notification routing | IR-6 | 03 |
| **Kinesis** | Log streaming pipeline | AU-6 | 03 |
| **Athena** | Log querying / analysis | AU-6 | 03 |
