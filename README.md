# ☁️ AWS Cloud Infrastructure Automation using Terraform

![AWS](https://img.shields.io/badge/Cloud-AWS-orange)
![Terraform](https://img.shields.io/badge/IaC-Terraform-purple)
![Linux](https://img.shields.io/badge/OS-Amazon%20Linux%202023-blue)
![Apache](https://img.shields.io/badge/Web%20Server-Apache-red)

## 📌 Project Overview

This project demonstrates automated provisioning of AWS cloud infrastructure using Terraform (Infrastructure as Code).

It includes AWS networking configuration, EC2 deployment, Apache web server hosting, and infrastructure monitoring using Amazon CloudWatch.

The objective is to build practical cloud infrastructure automation skills through hands-on implementation.

## 🎯 Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Configure VPC, public subnet and internet connectivity.
- Deploy an Amazon Linux 2023 EC2 instance.
- Configure Apache HTTP Server.
- Host a custom website on EC2.
- Monitor CPU utilization and network traffic using CloudWatch.
- Configure CloudWatch dashboards and CPU alarms.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud server hosting |
| AWS VPC | Network isolation |
| Public Subnet | Public connectivity |
| Internet Gateway | Internet access |
| Security Groups | Network access control |
| Terraform | Infrastructure as Code |
| Amazon Linux 2023 | Server operating system |
| Apache HTTP Server | Website hosting |
| Amazon CloudWatch | Infrastructure monitoring |
| Bash | Server configuration |
| Git & GitHub | Version control |

## 🏗️ Infrastructure Architecture
### AWS Infrastructure Architecture

![AWS Infrastructure Architecture](documentation/aws-infrastructure-architecture.png)

```text
                 Terraform
                     |
                     v
                  AWS VPC
                     |
                     v
                Public Subnet
                     |
                     v
                Internet Gateway
                     |
                     v
                 EC2 Instance
                     |
                     v
              Apache Web Server
                     |
                     v
              Hosted Website

             Amazon CloudWatch
                     |
             CPU & Network Metrics
                     |
                CPU Alarm
```

## 📊 Monitoring & Alerts

Amazon CloudWatch is used to monitor EC2 infrastructure performance.

Configured components:

- CPU Utilization monitoring.
- NetworkIn and NetworkOut metrics.
- CloudWatch monitoring dashboard.
- High CPU utilization alarm.
- Alarm threshold: 70%.
- Evaluation period: 5 minutes.

## 🖥️ Project Screenshots

### 1. Website Homepage

![Homepage](screenshots/01-homepage.png)

### 2. Infrastructure Overview

![Infrastructure Overview](screenshots/02-Infrastructure-overview.png)

### 3. Technology Stack

![Technology Stack](screenshots/03-technology-stack.png)

### 4. Monitoring & Architecture

![Monitoring Architecture](screenshots/04-monitoring-architecture.png)

### 5. CloudWatch Dashboard

![CloudWatch Dashboard](screenshots/05-cloudwatch-dashboard.png)

### 6. CloudWatch CPU Alarm

![CloudWatch CPU Alarm](screenshots/06-cloudwatch-cpu-alarm.png)

### Additional Infrastructure Screenshots

All infrastructure configuration screenshots are available in the `screenshots/` directory.

## 📁 Project Structure

```text
aws-cloud-infrastructure-automation/
│
├── documentation/
├── screenshots/
│   ├── 01-homepage.png
│   ├── 02-Infrastructure-overview.png
│   ├── 03-technology-stack.png
│   ├── 04-monitoring-architecture.png
│   ├── 05-cloudwatch-dashboard.png
│   ├── 06-cloudwatch-cpu-alarm.png
│   └── ...
│
├── scripts/
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── setup-webserver.sh
│   └── .terraform.lock.hcl
│
├── .gitignore
└── README.md
```

## 🚀 Key Learnings

- AWS cloud infrastructure provisioning.
- Terraform configuration and state management.
- VPC and subnet networking.
- EC2 deployment and Linux administration.
- Apache web server configuration.
- CloudWatch monitoring and alert configuration.
- Infrastructure as Code practices.
- Git and GitHub version control.

## 👨‍💻 Author

**Ashutosh Landage**

Cloud Computing | AWS | Linux | Terraform | Infrastructure Automation

---

⭐ If you find this project useful, feel free to explore the repository.