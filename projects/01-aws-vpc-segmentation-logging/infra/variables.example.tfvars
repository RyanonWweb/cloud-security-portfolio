# Terraform Variables — Example

# Required: your AWS region
aws_region = "us-east-1"

# Required: CIDR block for the VPC
vpc_cidr = "10.0.0.0/16"

# Optional: project tag applied to all resources
project_tag = "01-vpc-lab"

# Optional: name for CloudTrail trail
cloudtrail_trail_name = "portfolio-org-trail"

# Optional: S3 bucket name for CloudTrail logs (must be globally unique)
cloudtrail_log_bucket = "your-unique-bucket-name-cloudtrail-logs"

# Optional: single NAT gateway (true = cost savings, false = HA multi-AZ)
single_nat_gateway = true
