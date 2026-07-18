# 🚀 Highly Available Static Website on AWS using EC2, Application Load Balancer (ALB) & Auto Scaling

## 📌 Project Overview

This project demonstrates how to deploy a **Highly Available Static Website** on **Amazon Web Services (AWS)** using **Amazon EC2**, **Application Load Balancer (ALB)**, and **Auto Scaling Group (ASG)**.

The application is deployed across multiple Availability Zones to ensure **high availability**, **fault tolerance**, and **automatic scalability**. If an EC2 instance becomes unhealthy or traffic increases, AWS automatically replaces or scales the instances.

---

# 🏗️ Architecture

```
                    Internet
                        │
                        ▼
          Application Load Balancer (ALB)
                        │
          ┌─────────────┴─────────────┐
          ▼                           ▼
    EC2 Instance 1              EC2 Instance 2
      Apache Web Server          Apache Web Server
          │                           │
          └──────── Auto Scaling ─────┘
                        │
                     Amazon VPC
```

---

# ☁️ AWS Services Used

| Service                   | Purpose                                            |
| ------------------------- | -------------------------------------------------- |
| Amazon EC2                | Hosts the static website                           |
| Application Load Balancer | Distributes incoming traffic                       |
| Auto Scaling Group        | Automatically launches or terminates EC2 instances |
| Launch Template           | Blueprint for new EC2 instances                    |
| Amazon VPC                | Provides isolated networking                       |
| Public Subnets            | Hosts internet-facing resources                    |
| Internet Gateway          | Enables internet connectivity                      |
| Route Table               | Routes internet traffic                            |
| Security Groups           | Controls inbound and outbound traffic              |
| Target Group              | Registers EC2 instances for ALB                    |
| Amazon CloudWatch         | Monitors EC2 performance                           |

---

# ✨ Features

* High Availability
* Fault Tolerance
* Automatic Scaling
* Load Balancing
* Multi-AZ Deployment
* Apache Web Server
* CloudWatch Monitoring
* Infrastructure Automation

---

# 📂 Project Structure

```
Highly-Available-Static-Website-AWS/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── website/
│   ├── index.html
│   ├── style.css
│   └── images/
│
├── scripts/
│   └── install_apache.sh
│
├── architecture/
│   ├── architecture-diagram.png
│   └── architecture.drawio
│
├── screenshots/
│   ├── 01-vpc.png
│   ├── 02-subnets.png
│   ├── 03-security-group.png
│   ├── 04-ec2.png
│   ├── 05-apache.png
│   ├── 06-launch-template.png
│   ├── 07-target-group.png
│   ├── 08-alb.png
│   ├── 09-auto-scaling.png
│   ├── 10-cloudwatch.png
│   └── 11-website.png
│
└── docs/
    └── deployment-guide.pdf
```

---

# 📋 Prerequisites

* AWS Account
* Basic Linux Knowledge
* Amazon EC2
* Amazon VPC
* SSH Client
* Git & GitHub

---

# 🚀 Deployment Steps

## Step 1

Create a VPC

```
CIDR

10.0.0.0/16
```

---

## Step 2

Create two Public Subnets

```
Public Subnet 1

10.0.1.0/24

Availability Zone

ap-south-1a
```

```
Public Subnet 2

10.0.2.0/24

Availability Zone

ap-south-1b
```

---

## Step 3

Create an Internet Gateway and attach it to the VPC.

---

## Step 4

Create a Route Table.

Add Route

```
Destination

0.0.0.0/0

Target

Internet Gateway
```

Associate both public subnets.

---

## Step 5

Create a Security Group.

Allow

* SSH (22)
* HTTP (80)
* HTTPS (443)

---

## Step 6

Launch an EC2 Instance.

* Amazon Linux
* t2.micro
* Public Subnet
* Web Security Group

---

## Step 7

Install Apache

```bash
sudo yum update -y

sudo yum install httpd -y

sudo systemctl enable httpd

sudo systemctl start httpd
```

---

## Step 8

Deploy the Static Website

Copy the website files to

```
/var/www/html
```

---

## Step 9

Create an AMI.

---

## Step 10

Create a Launch Template.

---

## Step 11

Create a Target Group.

Protocol

```
HTTP

Port 80
```

---

## Step 12

Create an Application Load Balancer.

Attach the Target Group.

---

## Step 13

Create an Auto Scaling Group.

```
Minimum Capacity

2

Desired Capacity

2

Maximum Capacity

4
```

Scaling Policy

```
Target Tracking

Average CPU Utilization

50%
```

---

# 🧪 Testing

### Website Test

Open the ALB DNS Name.

```
http://<ALB-DNS-Name>
```

---

### High Availability Test

Terminate one EC2 instance.

Expected Result:

* ALB removes the unhealthy instance.
* Auto Scaling launches a new EC2 instance automatically.

---

### Auto Scaling Test

Generate CPU load.

```bash
stress --cpu 2 --timeout 300
```

Monitor CPU utilization in CloudWatch.

---

# 📸 Screenshots

Add screenshots for:

* VPC
* Public Subnets
* Security Group
* EC2 Instance
* Apache Running
* Launch Template
* Target Group
* Application Load Balancer
* Auto Scaling Group
* CloudWatch Metrics
* Website Running

---

# 💡 Learning Outcomes

* Designed a custom VPC
* Configured Security Groups
* Hosted a website on EC2
* Installed Apache Web Server
* Created a Launch Template
* Configured Target Groups
* Implemented an Application Load Balancer
* Configured an Auto Scaling Group
* Tested High Availability
* Monitored infrastructure using CloudWatch

---

# 🔮 Future Enhancements

* Add HTTPS using AWS Certificate Manager
* Configure Amazon Route 53
* Deploy website using S3 + CloudFront
* Automate deployment using Terraform
* Configure CI/CD using GitHub Actions

---

# 👨‍💻 Author

**Sandeep Kumar Saini**

* B.Tech CSE Student
* AWS & Full Stack Developer
* GitHub: https://github.com/sandeepksaini17

---

# ⭐ Support

If you found this project useful, consider giving it a ⭐ on GitHub.

Happy Learning! 🚀
# Highly-Available-Static-Website-AWS
