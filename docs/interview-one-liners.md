# Interview One-Liners

> Quick, confident answers for common interview questions — tie each one back to a project.

---

## "Tell me about your cloud security experience."

> "I've built a hands-on portfolio of five cloud security projects covering networking, identity, logging, application security, and GRC documentation. Each project maps directly to NIST 800-53 controls and includes validation evidence — not just infrastructure code."

---

## "How do you approach least privilege in AWS?"

> "I start with deny-by-default, then scope roles to specific resources and actions using condition keys. I layer on permission boundaries to cap what any role can do regardless of attached policies, and use SCPs at the org level to enforce guardrails across accounts. I built this out in Project 02 and mapped it to AC-2 and AC-6."

---

## "What's your logging strategy for a cloud environment?"

> "I centralize everything into a single audit trail — CloudTrail for API calls, VPC Flow Logs for network traffic, and application logs to CloudWatch. I set retention policies for compliance requirements and build alerting around high-severity events like root login or open security group changes. Project 03 walks through this end to end."

---

## "How familiar are you with NIST RMF?"

> "I'm familiar with all six RMF steps: Categorize, Select, Implement, Assess, Authorize, Monitor. I've built a mini ATO package that covers the documentation artifacts from steps 1 through 3 — SSP, risk register, and control implementation statements — and I've mapped hands-on work to specific 800-53 control families across my projects."

---

## "What would you do if an S3 bucket was exposed publicly?"

> "First, isolate and confirm scope — check S3 Block Public Access settings, bucket policy, and ACLs. Then immediately remediate: enable Block Public Access, revoke the policy. Pull CloudTrail logs to identify what was accessed and when. Check for any data exfiltration indicators in VPC Flow Logs. Document the timeline, notify stakeholders per IR plan, and write up a corrective action. Tag it as a POA&M item if controls failed. I have a runbook template for exactly this in the portfolio."

---

## "What's the difference between a security group and a NACL?"

> "Security groups are stateful and instance-level — return traffic is automatically allowed. NACLs are stateless and subnet-level — you have to explicitly allow inbound and outbound. I use both: SGs for fine-grained instance access, NACLs as a coarser subnet-level deny layer. Both map to NIST SC-7 boundary protection."

---

## "What does a System Security Plan include?"

> "An SSP covers system description, categorization (using FIPS 199), boundary definition, interconnections, user types, and for each applicable control — an implementation statement explaining how the control is met, who's responsible, and what evidence exists. It's the core artifact for the Authorize step in RMF. My Project 05 is a condensed version of this for a sample cloud system."

---

## "What NIST controls do you know well?"

> "I've mapped implementations to AC (access control), AU (audit), SC (system comms and protection), CM (config management), IR (incident response), RA (risk assessment), and CA (assessment and authorization). I know the intent of each family and can tie specific AWS services to specific controls — for example, CloudTrail → AU-2, SGs + NACLs → SC-7, IAM roles → AC-6."
