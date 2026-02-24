# Deployment Runbook — Project 01: VPC Segmentation

## Prerequisites

- AWS CLI configured with admin credentials (or least-privilege deploy role)
- Terraform >= 1.5.0 installed
- S3 bucket for Terraform state (or use local state for lab)

## Steps

### 1. Clone the repo
```bash
git clone https://github.com/YOUR_USERNAME/cloud-security-portfolio.git
cd cloud-security-portfolio/projects/01-aws-vpc-segmentation-logging/infra/terraform
```

### 2. Initialize Terraform
```bash
cp variables.example.tfvars terraform.tfvars
# Edit terraform.tfvars with your region, profile, etc.
terraform init
```

### 3. Review the plan
```bash
terraform plan -var-file="terraform.tfvars" -out=tfplan
# Review output — confirm subnets, SGs, NACLs, CloudTrail match expected
```

### 4. Apply
```bash
terraform apply tfplan
```

### 5. Verify deployment
```bash
# Confirm VPC exists
aws ec2 describe-vpcs --filters "Name=tag:Project,Values=01-vpc-lab"

# Confirm CloudTrail active
aws cloudtrail get-trail-status --name portfolio-org-trail

# Confirm Flow Logs
aws ec2 describe-flow-logs
```

### 6. Document evidence
- Screenshot: VPC subnets in console
- Screenshot: SG inbound rules
- Screenshot: CloudTrail enabled

---

## Expected State After Deployment

- VPC with 6 subnets (2 public, 2 private-app, 2 private-data) across 2 AZs
- IGW attached to public subnets
- NAT Gateway in each public subnet (or single NAT for lab cost savings)
- 3 distinct SGs: ALB, App, Data
- CloudTrail org trail to S3
- VPC Flow Logs to CloudWatch Logs
