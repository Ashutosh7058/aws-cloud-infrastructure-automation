# ☁️ AWS Cloud Infrastructure Automation using Terraform

![AWS](https://img.shields.io/badge/Cloud-AWS-orange)
![Terraform](https://img.shields.io/badge/IaC-Terraform-purple)
![Linux](https://img.shields.io/badge/OS-Amazon%20Linux%202023-blue)
![Apache](https://img.shields.io/badge/Web%20Server-Apache-red)

## 📌 Project Overview

This project demonstrates automated provisioning of AWS cloud infrastructure using Terraform (Infrastructure as Code).

It includes AWS networking configuration, EC2 deployment, Apache web server hosting, and infrastructure monitoring using Amazon CloudWatch.

A custom website was deployed and hosted on an Amazon Linux 2023 EC2 instance using the Apache HTTP Server.

The objective is to develop practical cloud infrastructure, Linux administration, AWS networking, and Infrastructure as Code skills through hands-on implementation.

## 🎯 Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Configure Virtual Private Cloud (VPC) and public subnet.
- Establish internet connectivity using an Internet Gateway and route table.
- Deploy an Amazon Linux 2023 EC2 instance.
- Configure security groups for controlled network access.
- Configure Apache HTTP Server.
- Host a custom website on EC2.
- Monitor CPU utilization and network traffic using CloudWatch.
- Configure CloudWatch dashboards and CPU utilization alarms.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud server hosting |
| AWS VPC | Network isolation |
| Public Subnet | Public network connectivity |
| Internet Gateway | Internet access |
| Route Tables | Network traffic routing |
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

### Infrastructure Flow

```text
                  Terraform
                      |
                      v
                   AWS VPC
                      |
          +-----------+-----------+
          |                       |
     Public Subnet          Internet Gateway
          |                       |
          |                  Route Table
          |                       |
          +-----------------------+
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
              +-------+-------+
              |               |
          CPU Metrics    Network Metrics
              |
           CPU Alarm
```

## 📊 Monitoring & Alerts

Amazon CloudWatch is used to monitor EC2 infrastructure performance.

### Configured Monitoring Components

- CPU Utilization monitoring.
- NetworkIn and NetworkOut metrics.
- CloudWatch monitoring dashboard.
- High CPU utilization alarm.

### CPU Alarm Configuration

| Parameter | Configuration |
|---|---|
| Alarm Name | EC2-High-CPU-Utilization |
| Metric | CPUUtilization |
| Threshold | Above 70% |
| Evaluation Period | 5 minutes |
| Statistic | Average |
| Resource | EC2 Instance |

## 🖥️ Project Screenshots

### 1. Website Homepage

![Homepage](screenshots/01-homepage.png)

### 2. Infrastructure Overview

![Infrastructure Overview](screenshots/02-Infrastructure-overview.png)

### 3. Technology Stack

![Technology Stack](screenshots/03-technology-stack.png)

### 4. Monitoring & Architecture

![Monitoring Architecture](screenshots/04-monitoring-architecture.png)

### 5. CloudWatch
## 5. Amazon CloudWatch Monitoring

Amazon CloudWatch was configured to monitor the performance of the EC2 instance and visualize infrastructure metrics.

### Monitoring Features

- **CPU Utilization:** Monitored EC2 CPU performance.
- **Network Traffic:** Tracked NetworkIn and NetworkOut metrics.
- **CloudWatch Dashboard:** Created a custom dashboard for infrastructure monitoring.
- **CPU Alarm:** Configured an alarm with a threshold above 70% and a 5-minute evaluation period.

### Monitoring Configuration

| Metric | Configuration |
|---|---|
| Service | Amazon CloudWatch |
| CPU Metric | CPUUtilization |
| Network Metrics | NetworkIn, NetworkOut |
| Alarm Threshold | Above 70% |
| Evaluation Period | 5 minutes |
| Dashboard | Cloud-Infrastructure-monitoring |

**Note:** AWS infrastructure resources were terminated after project completion to avoid ongoing resource costs. Monitoring screenshots are retained in this repository as implementation evidence.
