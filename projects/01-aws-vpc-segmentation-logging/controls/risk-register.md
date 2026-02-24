# Risk Register — Project 01

| Risk ID | Description | Likelihood | Impact | Risk Level | Controls Applied | Residual Risk |
|---------|------------|-----------|--------|-----------|-----------------|--------------|
| R-01 | External attacker compromises public-facing load balancer | Medium | High | High | SG HTTPS-only, WAF (future), CloudTrail alerting | Medium |
| R-02 | Misconfigured SG allows unintended cross-tier access | Low | High | Medium | Default deny SGs, peer review of IaC changes | Low |
| R-03 | Audit logs deleted or tampered | Low | High | Medium | S3 Object Lock + CloudTrail log validation | Low |
| R-04 | NAT Gateway misconfiguration exposes private subnet | Low | Medium | Low | IaC-managed, restricted IAM for changes | Low |
| R-05 | VPC Flow Logs not capturing all traffic | Low | Medium | Low | Flow logs enabled at VPC level (all subnets) | Low |
