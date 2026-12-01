# Troubleshooting: Duplicate AWS Key Pair and Security Group

## 1. Problem Description

While executing `terraform apply`, Terraform successfully created the default VPC but failed when creating the EC2 key pair and security group.

### Error 1: Duplicate EC2 Key Pair

```text
Error: importing EC2 Key Pair (terra-key-ec2):
api error InvalidKeyPair.Duplicate:
The keypair already exists
```

### Error 2: Duplicate Security Group

```text
Error: creating Security Group (automate-sg):
api error InvalidGroup.Duplicate:
The security group 'automate-sg' already exists
```

## 2. Root Cause

The EC2 key pair (`terra-key-ec2`) and security group (`automate-sg`) had already been created in AWS through an earlier Terraform practical.

However, the current Terraform configuration was attempting to create these resources again.

Terraform uses its state file (`terraform.tfstate`) to track the infrastructure it manages.

When an existing AWS resource is not recorded in the current Terraform state, Terraform may attempt to create it again, resulting in duplicate resource errors.

## 3. Solution: Import Existing AWS Resources

Instead of deleting the existing resources, I used `terraform import` to bring them under Terraform management.

### Step 1: Find the existing Security Group ID

```powershell
aws ec2 describe-security-groups --filters Name=group-name,Values=automate-sg --region us-east-1 --query "SecurityGroups[*].[GroupId,VpcId,GroupName]" --output table
```

This command retrieves the existing security group's ID, VPC ID, and name.

### Step 2: Import the EC2 Key Pair

```powershell
terraform import aws_key_pair.my_key terra-key-ec2
```

### Step 3: Import the Security Group

Replace `sg-xxxxxxxx` with the actual security group ID obtained in Step 1.

```powershell
terraform import aws_security_group.my_security_gp sg-xxxxxxxx
```

### Step 4: Import the Default VPC (if not already tracked)

```powershell
terraform import aws_default_vpc.default vpc-06e414f987480b838
```

### Step 5: Verify Terraform State

```powershell
terraform state list
```

Expected resources:

```text
aws_default_vpc.default
aws_key_pair.my_key
aws_security_group.my_security_gp
```

### Step 6: Generate a New Execution Plan

```powershell
terraform plan
```

Review the plan carefully before applying any changes.

If the plan shows unexpected resource replacements or deletions, investigate before proceeding.

## 4. Important Terraform Concepts Learned

- **Terraform State:** Tracks resources managed by Terraform.
- **Terraform Import:** Brings existing infrastructure into Terraform state.
- **Duplicate Resource Error:** Occurs when Terraform attempts to create a resource that already exists in AWS.
- **Resource Management:** Existing infrastructure can be managed without recreating it.
- **Terraform Plan:** Helps identify infrastructure changes before applying them.

## 5. Best Practices

1. Check existing AWS resources before creating new ones.
2. Use `terraform state list` to inspect resources tracked by Terraform.
3. Use `terraform import` when adopting existing infrastructure.
4. Review `terraform plan` before running `terraform apply`.
5. Never delete Terraform state files casually.
6. Never commit Terraform state files, AWS credentials, or private SSH keys to GitHub.

## 6. References

- [Terraform Import Documentation](https://developer.hashicorp.com/terraform/cli/import)
- [Terraform State Documentation](https://developer.hashicorp.com/terraform/language/state)
- [AWS EC2 Key Pairs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html)
- [AWS Security Groups](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html)

---

## Error Screenshot

![Terraform Duplicate Key Pair and Security Group Error](../../screenshots/errors/Screenshot%20(207).png)

---

**Learning Outcome:** Learned how to identify duplicate AWS resources, understand Terraform state management, and import existing AWS infrastructure into Terraform instead of recreating it.