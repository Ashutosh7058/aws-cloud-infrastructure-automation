# AWS Cloud Infrastructure Automation using Terraform

## Project Overview

This project demonstrates automated provisioning of cloud infrastructure on Amazon Web Services (AWS) using Terraform (Infrastructure as Code).

The project provisions a secure AWS networking environment, deploys an Amazon EC2 instance, hosts a website using Apache HTTP Server, and monitors infrastructure performance using Amazon CloudWatch.

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Configure VPC, public subnet and internet connectivity.
- Deploy an Amazon Linux 2023 EC2 instance.
- Configure Apache HTTP Server to host a website.
- Monitor EC2 CPU utilization and network traffic.
- Configure CloudWatch dashboards and CPU alarms.

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud server hosting |
| AWS VPC | Virtual private cloud networking |
| Public Subnet | Public network connectivity |
| Internet Gateway | Internet access |
| Security Groups | Network traffic control |
| Terraform | Infrastructure as Code |
| Amazon Linux 2023 | Server operating system |
| Apache HTTP Server | Website hosting |
| Amazon CloudWatch | Monitoring and alerts |
| Bash | Server configuration |

## AWS Infrastructure

The project includes:

- Custom VPC
- Public subnet
- Internet Gateway
- Public route table
- Route table association
- EC2 security group
- Amazon EC2 instance (t3.micro)

## Monitoring and Alerts

Amazon CloudWatch is used to monitor infrastructure performance.

Configured monitoring components:

- EC2 CPU utilization metric.
- NetworkIn and NetworkOut metrics.
- CloudWatch monitoring dashboard.
- High CPU utilization alarm with a threshold of 70%.
- Five-minute alarm evaluation period.

## Project Architecture

Terraform → AWS VPC → Public Subnet → EC2 Instance → Apache Web Server

Amazon CloudWatch monitors EC2 CPU utilization and network traffic.

## Project Structure

```text
aws-infrastructure-automation/
│
├── documentation/
├── screenshots/
├── scripts/
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── setup-webserver.sh
│
└── README.md
```

## Screenshots

Project screenshots are available in the `screenshots/` directory.

They demonstrate:

- Website deployment
- AWS infrastructure configuration
- EC2 instance details
- VPC and subnet configuration
- Route table configuration
- CloudWatch dashboard and alarm
- Terraform execution

## Key Learnings

- AWS infrastructure provisioning using Terraform.
- Cloud networking and VPC configuration.
- EC2 instance deployment and Linux administration.
- Apache web server installation and configuration.
- CloudWatch monitoring and alarm configuration.
- Infrastructure as Code concepts.

## Author

Ashutosh Landage

Cloud Computing | AWS | Linux | Terraform