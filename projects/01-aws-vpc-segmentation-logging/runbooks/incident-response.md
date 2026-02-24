# Incident Response Runbook — Project 01

## Scenario: Unexpected Cross-Tier Traffic Detected

### Detection
- VPC Flow Log `REJECT` entries from unexpected source → alert in CloudWatch
- Or: Flow log `ACCEPT` on DB port from public subnet IP

### Response Steps

1. **Identify source/destination**: Query Flow Logs in CloudWatch Insights
   ```
   fields @timestamp, srcAddr, dstAddr, dstPort, action
   | filter action = "ACCEPT" and dstPort = 5432 and srcAddr like "10.0.0."
   | sort @timestamp desc
   ```
2. **Identify EC2 instance**: Map src IP to ENI → instance ID
3. **Isolate instance**: Move to quarantine SG (all traffic denied)
4. **Preserve evidence**: Snapshot EBS, capture VPC Flow Logs timeframe
5. **Investigate**: CloudTrail for API calls from that instance's role
6. **Remediate**: Patch or rebuild from known-good AMI
7. **Document**: Write up timeline and update risk register

---

## Scenario: Root Account Login Detected

### Detection
- CloudWatch alarm: `{ ($.userIdentity.type = "Root") }` in CloudTrail

### Response Steps

1. Immediately notify team lead / security officer
2. Check CloudTrail: what actions did root perform?
3. If unauthorized: rotate root credentials, review all recent API activity
4. Check MFA status: `aws iam get-account-summary`
5. Document in POA&M and incident log
