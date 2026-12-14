# AWS Cloud Infrastructure Automation – Deployment Guide

## 1. Project Requirements

Before starting, ensure you have:

- An AWS account.
- AWS CLI installed.
- Terraform installed.
- Git installed.
- Visual Studio Code.
- An EC2 SSH key pair created in your selected AWS region.

## 2. AWS Configuration

Configure AWS CLI using:

```bash
aws configure
```

Enter your AWS access key, secret key and preferred region.

**Project region:** `ap-south-1` (Mumbai)

Never upload AWS credentials or private SSH keys to GitHub.

## 3. Clone the Repository

```bash
git clone https://github.com/Ashutosh7058/aws-infrastructure-automation.git
```

Navigate to the Terraform directory:

```bash
cd aws-infrastructure-automation/terraform
```

## 4. Configure Terraform Variables

The repository does not include `terraform.tfvars` because it is excluded for security.

Create your own `terraform.tfvars` file inside the `terraform` directory.

Provide the required values using the variable names defined in `variables.tf`.

For example:

```hcl
my_ip         = "YOUR_PUBLIC_IP/32"
project_name  = "cloud-project"
vpc_cidr      = "10.0.0.0/16"
ami_id        = "YOUR_VALID_AMAZON_LINUX_AMI"
instance_type = "t3.micro"
key_name      = "YOUR_EC2_KEY_PAIR_NAME"
```

Replace the example values with appropriate values for your AWS account and region.

Do not upload this file to GitHub.

## 5. Initialize and Validate Terraform

Initialize the Terraform working directory:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the proposed infrastructure changes:

```bash
terraform plan
```

Only proceed when the plan has been reviewed and the proposed changes and costs are understood.

## 6. Provision AWS Infrastructure

To provision infrastructure in a new environment:

```bash
terraform apply
```

Review the execution plan and type `yes` only after confirming the proposed resources and costs.

The Terraform configuration provisions AWS networking and an EC2 instance.

**Important:** The existing project EC2 instance was configured with Apache separately and its website was customized manually. The included `setup-webserver.sh` script is used as EC2 user data during a fresh instance launch. Review Terraform plans carefully because changes to certain EC2 attributes can require instance replacement.

## 7. EC2 Access

Connect to the EC2 instance using SSH:

```bash
ssh -i "path-to-your-key.pem" ec2-user@YOUR_PUBLIC_IP
```

Replace the key path and public IP with your actual values.

## 8. Apache Web Server

For a fresh deployment, the included setup script installs and starts Apache through EC2 user data.

Verify the Apache service:

```bash
sudo systemctl status httpd
```

If Apache is not installed, install it manually:

```bash
sudo dnf install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
```

Access the hosted website using:

```text
http://YOUR_PUBLIC_IP
```

## 9. CloudWatch Monitoring

The project uses Amazon CloudWatch for:

- EC2 CPU utilization monitoring.
- NetworkIn and NetworkOut metrics.
- Infrastructure monitoring dashboard.
- High CPU utilization alarm.

Configured CPU alarm:

- Threshold: Above 70%.
- Evaluation period: 5 minutes.

## 10. Infrastructure Verification

Check the Terraform configuration:

```bash
terraform plan
```

When the infrastructure matches the saved Terraform configuration, the expected result is:

```text
No changes. Your infrastructure matches the configuration.
```

## 11. AWS Resource Cleanup

When the infrastructure is no longer required, review the resources and costs.

To preview Terraform-managed resource destruction:

```bash
terraform plan -destroy
```

Only after carefully reviewing the destruction plan, run:

```bash
terraform destroy
```

**Warning:** This can permanently delete the EC2 instance, networking resources and associated infrastructure. Back up anything you need first.

Stopping EC2 is different from terminating it. EBS storage can continue to incur charges while the instance is stopped.