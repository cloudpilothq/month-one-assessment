# TechCorp Web Application Infrastructure

This project contains a Terraform configuration to provision a high-availability infrastructure in AWS, as part of the TechCorp web application requirements.

## Prerequisites
- **AWS CLI** configured successfully on your operational machine.
- **Terraform** installed.
- Ensure the specified EC2 Key pair (e.g., `techcorp-key`) already exists in the selected AWS region or provision one directly from AWS console prior to running the commands.

## Deployment Steps

1. **Clone the repository** (if not already done).
2. **Review configurations** in `terraform.tfvars` ensuring IP bounds and exact values match your specific constraints (such as replacing `197.211.57.13/32` with your external accessible IP).
3. **Initialize Terraform:**
   ```bash
   terraform init
   ```
4. **View Execution Plan:**
   ```bash
   terraform plan
   ```
5. **Apply Infrastructure Changes:**
   ```bash
   terraform apply
   ```
   *Type `yes` when prompted to confirm the changes.*

## Testing connectivity
1. **Access Web App**: Wait up to 5 minutes after EC2 instances turn to *Status Checks: 2/2* state. Navigate to the `alb_dns_name` URL to view the default Apache page and EC2 instance IDs round-robining depending on the AZ.
2. **Connect to Bastion**: From the root of this app, grab the outputs and run: `ssh -i <your-key-file> ec2-user@<bastion-public-ip>`.
3. **Internal SSH to Web / DB node**: While SSH'd into the Bastion Host, run `ssh techadmin@<internal-web-ip-or-db-ip>`. When prompted, provide the password configured by the bootstrap script: `techpassword123`.

## Cleanup
To destroy instances and delete all provisioned AWS services:
```bash
terraform destroy
```
*Type `yes` to confirm destruction.*
