# AWS Cloud Infrastructure Automation – Deployment Guide

## 1. Project Requirements

Before starting, ensure you have:

- An AWS account.
- AWS CLI installed.
- Terraform installed.
- Git installed.
- Visual Studio Code.
- An SSH key pair for EC2 access.

## 2. AWS Configuration

Configure AWS CLI using:

```bash
aws configure
```

Enter your AWS access key, secret key and preferred region.

Project region:

```text
ap-south-1 (Mumbai)
```

Never upload AWS credentials or private SSH keys to GitHub.

## 3. Clone the Repository

```bash
git clone https://github.com/Ashutosh7058/aws-cloud-infrastructure-automation.git
```

Navigate to the project:

```bash
cd aws-cloud-infrastructure-automation/terraform
```

## 4. Initialize Terraform

Download the required Terraform provider:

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

Only proceed when the plan has been reviewed and the proposed changes are understood.

## 5. Provision AWS Infrastructure

To provision infrastructure when setting up a new environment:

```bash
terraform apply
```

Review the execution plan and type `yes` only after confirming the proposed resources and costs.

The project Terraform configuration provisions AWS networking and an EC2 instance.

**Important:** The existing project EC2 instance was configured with Apache separately. The included `setup-webserver.sh` script is provided for server setup; adding or changing EC2 user data can trigger instance replacement, so review the Terraform plan carefully.

## 6. EC2 Access

Connect to the EC2 instance using SSH:

```bash
ssh -i "path-to-your-key.pem" ec2-user@YOUR_PUBLIC_IP
```

Replace the key path and public IP with your actual values.

## 7. Apache Web Server

Install Apache on Amazon Linux 2023:

```bash
sudo dnf install httpd -y
```

Start Apache:

```bash
sudo systemctl start httpd
```

Enable Apache at system startup:

```bash
sudo systemctl enable httpd
```

Check service status:

```bash
sudo systemctl status httpd
```

Access the hosted website using:

```text
http://YOUR_PUBLIC_IP
```

## 8. CloudWatch Monitoring

The project uses Amazon CloudWatch for:

- EC2 CPU utilization monitoring.
- NetworkIn and NetworkOut metrics.
- Infrastructure monitoring dashboard.
- High CPU utilization alarm.

Configured CPU alarm:

- Threshold: Above 70%.
- Evaluation period: 5 minutes.

## 9. Infrastructure Verification

Check the Terraform configuration:

```bash
terraform plan
```

When the infrastructure matches the saved Terraform configuration, the expected result is:

```text
No changes. Your infrastructure matches the configuration.
```

## 10. AWS Resource Cleanup

When the infrastructure is no longer required, review the resources and costs.

To remove Terraform-managed infrastructure:

```bash
terraform plan -destroy
```

Only after carefully reviewing the destruction plan, run:

```bash
terraform destroy
```

**Warning:** This can permanently delete the EC2 instance, networking resources and associated infrastructure. Back up anything you need first.

Stopping EC2 is different from terminating it. EBS storage can continue to incur charges while the instance is stopped.