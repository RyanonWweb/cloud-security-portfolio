# Teardown Runbook — Project 01

> ⚠️ This will destroy all provisioned resources. Confirm evidence is saved and screenshots are committed before proceeding.

## Steps

```bash
cd projects/01-aws-vpc-segmentation-logging/infra/terraform

# Review what will be destroyed
terraform plan -destroy -var-file="terraform.tfvars"

# Destroy all resources
terraform destroy -var-file="terraform.tfvars" -auto-approve
```

## Post-Teardown Verification

```bash
# Confirm VPC is gone
aws ec2 describe-vpcs --filters "Name=tag:Project,Values=01-vpc-lab"
# Expected: empty list

# Confirm CloudTrail deleted (if project-specific trail)
aws cloudtrail describe-trails
```

## Data Retention Note

- CloudTrail logs in S3 persist after teardown (intentional — retain logs)
- Delete the S3 log bucket manually only if you're done with the lab entirely
- VPC Flow Logs in CloudWatch auto-expire per retention setting
