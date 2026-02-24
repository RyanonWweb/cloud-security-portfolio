# Evidence Collection Notes

**Project**: *(project name)*
**Date Collected**: *(date)*
**Collected By**: *(name)*

---

## Purpose

This document records the validation evidence demonstrating that security controls are implemented and operating effectively.

---

## Screenshots Index

| Screenshot File | What It Shows | Control(s) Evidenced |
|----------------|--------------|---------------------|
| `screenshots/cloudtrail-enabled.png` | CloudTrail trail active in all regions | AU-2 |
| `screenshots/iam-role-policy.png` | IAM role policy JSON with least privilege | AC-6 |
| `screenshots/sg-rules.png` | Security group inbound rules restricted | SC-7 |
| `screenshots/config-rule-pass.png` | AWS Config rule evaluation = COMPLIANT | CM-6 |
| `screenshots/mfa-enforced.png` | IAM policy requiring MFA for sensitive actions | IA-3 |

---

## Validation Tests Performed

### Test 1: Verify CloudTrail is Logging

**Command / Method**:
```bash
aws cloudtrail get-trail-status --name <trail-name>
# Confirm: IsLogging = true
```

**Result**: ✅ Pass
**Notes**: Trail covers all regions, log file validation enabled.

---

### Test 2: Verify S3 Bucket Not Public

**Command / Method**:
```bash
aws s3api get-bucket-policy-status --bucket <bucket-name>
aws s3api get-public-access-block --bucket <bucket-name>
```

**Result**: ✅ Pass — Block Public Access all set to `true`

---

### Test 3: Verify Least Privilege (Policy Simulator)

**Method**: AWS IAM Policy Simulator — tested role against admin actions

**Result**: ✅ All admin actions denied, only scoped actions allowed
**Screenshot**: `screenshots/policy-simulator.png`

---

### Test 4: Verify TLS Enforcement

**Command / Method**:
```bash
curl -I https://<endpoint>
# Check: HTTP/2 200, TLS 1.2+
```

**Alternate**: SSL Labs scan or `nslookup` + browser cert check

**Result**: ✅ TLS 1.2 enforced, HTTP redirects to HTTPS

---

## Gaps Identified During Validation

| Finding | Severity | Description | Remediation |
|---------|----------|-------------|-------------|
| *(finding)* | Low/Med/High | *(details)* | *(plan)* |

---

## Sign-Off

> "I attest that the above evidence was collected from a live environment and accurately represents the control implementations as of the date above."

**Signature**: *(your name)* | **Date**: *(date)*
