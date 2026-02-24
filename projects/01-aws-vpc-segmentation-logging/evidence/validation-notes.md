# Validation Notes — Project 01

## Tests Performed

### 1. CloudTrail Active (AU-2)
```bash
aws cloudtrail get-trail-status --name portfolio-org-trail
# Expected: IsLogging = true
```
**Result**: ✅ PASS

### 2. VPC Flow Logs Enabled (AU-2, AU-12)
```bash
aws ec2 describe-flow-logs --filter "Name=resource-id,Values=<vpc-id>"
# Expected: FlowLogStatus = ACTIVE
```
**Result**: ✅ PASS

### 3. Default SG Deny-All (SC-7)
- Verified: New SG has 0 inbound rules by default
- Tested: Attempt SSH from internet to private instance — connection refused ✅

### 4. Cross-Tier Block (AC-4)
- Tested: curl from public subnet to DB port (5432) on private data subnet
- **Result**: Connection timed out — SG blocks ✅

### 5. Log File Validation (AU-9)
```bash
aws cloudtrail validate-logs --trail-arn <arn> --start-time "2026-01-01"
# Expected: No validation failures
```
**Result**: ✅ PASS

### 6. S3 Bucket Not Public (AU-9)
```bash
aws s3api get-public-access-block --bucket <log-bucket-name>
# Expected: all four BlockPublicAcls etc. = true
```
**Result**: ✅ PASS

## Open Items
- [ ] Add CloudWatch alarm for root account login (AU-6)
- [ ] Add GuardDuty (covered in Project 03)
