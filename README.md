# AWS EC2 Auto Scaling and Security Implementation

## Project Overview

This project demonstrates the deployment of a **secure and scalable cloud infrastructure** using **Amazon Web Services (AWS)**. The system automatically adjusts compute resources based on workload demand while enforcing security best practices through IAM policies and firewall configurations.

The implementation showcases core cloud computing concepts including:

* Virtual Machine deployment (EC2)
* Auto Scaling based on CPU utilization
* Application Load Balancing
* Identity and Access Management (IAM)
* Network security using Security Groups
* Monitoring using CloudWatch

---

## Objective

The objective of this project is to:

* Create a virtual machine environment in AWS.
* Implement **automatic scaling policies** based on system load.
* Configure **security mechanisms** to restrict access and protect infrastructure.
* Demonstrate real-time scaling behavior through workload simulation.

---

## Architecture Overview

```
                   Internet Users
                          │
                Application Load Balancer
                          │
        ┌─────────────────────────────────┐
        │        Auto Scaling Group       │
        │                                 │
        │   EC2 Instance   EC2 Instance   │
        │        │              │          │
        └─────────────────────────────────┘
                          │
                  Launch Template
                          

---

## AWS Services Used

| Service                   | Purpose                        |
| ------------------------- | ------------------------------ |
| EC2                       | Virtual machine hosting        |
| Auto Scaling Group        | Automatic scaling of instances |
| Application Load Balancer | Traffic distribution           |
| Security Groups           | Firewall protection            |

---

## Features Implemented

### Auto Scaling

* Target tracking scaling policy
* Metric: **Average CPU Utilization**
* Target value: **60%**
* Minimum instances: **1**
* Maximum instances: **5**

System automatically:

* Adds instances during high CPU load
* Terminates instances during low demand

---

### Security Implementation

#### IAM Security

* Dedicated IAM users and roles
* Least privilege access principle
* Restricted administrative permissions

#### Network Security

* HTTP (Port 80) allowed publicly
* Instance-level firewall using Security Groups

---

### Load Balancing

* Application Load Balancer distributes incoming traffic.
* Health checks ensure only healthy instances receive requests.
* High availability across multiple availability zones.

---

## Repository

```
https://github.com/subhranildas/aws-ec2-autoscaling
```

## Demonstration

Run load test on an instance:

```bash
bash scripts/load-test.sh
```

Observation:

AWS Console → EC2 → Auto Scaling Groups → Activity

New instances will launch automatically when CPU utilization increases.

## Demo Video

Attached.

---

## Learnings

Through this project, the following cloud concepts were implemented:

* Elastic infrastructure design
* High availability architecture
* Automated scaling strategies
* Cloud security best practices

---

## Future Improvements

* Infrastructure as Code using Terraform
* HTTPS with ACM certificates
* CI/CD deployment pipeline
* Containerization using ECS or Kubernetes
* Cost optimization policies

---

## Author

**Subhranil Das(M25AI2008)**

---

