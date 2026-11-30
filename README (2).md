# 🎓 Dnyanarambh – Student Induction Management Platform

> A full-stack, cloud-enabled student induction management platform developed for the 15-day induction program at DPGU – School of Management & Research (SMR).

> **Repository Note:** This repository serves as a project showcase, technical documentation and engineering case study. The application source code is intentionally kept private because it was developed for institutional use.

![React](https://img.shields.io/badge/React-19-61DAFB?logo=react&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?logo=typescript&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-20-339933?logo=nodedotjs&logoColor=white)
![Express](https://img.shields.io/badge/Express.js-000000?logo=express)
![MongoDB](https://img.shields.io/badge/MongoDB-Atlas-47A248?logo=mongodb&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?logo=terraform&logoColor=white)
![GitLab](https://img.shields.io/badge/GitLab-CI%2FCD-FC6D26?logo=gitlab&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?logo=git&logoColor=white)

## 📖 Problem Statement

Every academic year, DPGU welcomes first-year students through its 15-day induction program, **Dnyanarambh**. Managing student registrations, login credentials, event schedules and communication manually can become time-consuming and inefficient.

This project digitalizes the induction workflow through a centralized platform, enabling staff to manage program activities and students to access relevant schedules and information.

## 🌍 Real-World Usage

Dnyanarambh was successfully deployed and used during DPGU SMR's actual student induction program in August 2026. Approximately 80–90 students were registered on the first day of use.

The application was subsequently extended into a Cloud & DevOps capstone project to demonstrate automated infrastructure provisioning, containerized deployment, continuous delivery and cloud monitoring.

**Previous web deployment:** [dnyanarambh.pages.dev](https://dnyanarambh.pages.dev/) — current availability is not verified.

## ✨ Key Features

- Year-wise administration and multi-year reusability.
- Role-based staff and student authentication.
- Student registration and email onboarding.
- Interactive 15-day induction timeline.
- Event, venue and schedule management with validations.
- Program-wise, day-wise and category-wise filtering and search.
- Student data export in CSV format.
- Responsive user interface and Progressive Web App (PWA) support.
- Containerized application and automated cloud deployment.

## 🛠️ Technology Stack

| Layer | Technologies |
| --- | --- |
| Frontend | React 19, TypeScript, Vite, Tailwind CSS |
| Backend | Node.js, Express.js |
| Database | MongoDB Atlas, Mongoose |
| Authentication | JWT, bcryptjs |
| Email | Nodemailer, Brevo SMTP |
| Containerization | Docker, multi-stage builds |
| Infrastructure as Code | Terraform |
| Version Control & CI/CD | Git, GitHub, GitLab CI/CD |
| Cloud Infrastructure | AWS VPC, EC2, ECS, ECR, ALB, Auto Scaling, EBS |
| Security | AWS IAM, Secrets Manager, Security Groups, GitLab OIDC |
| Monitoring | Amazon CloudWatch |

[**View Detailed Technology Stack →**](Tech-Stack.md)

## 🏗️ Cloud Architecture

The capstone deployment uses Amazon ECS with EC2-backed capacity. A multi-stage Docker build packages the frontend and backend into a single deployable container. Express serves the application and API, while MongoDB Atlas provides persistent database storage.

```mermaid
flowchart TD
    U[Users] --> ALB[Application Load Balancer]
    subgraph VPC[AWS VPC - Public Subnets]
        ALB --> ECS[Amazon ECS Service]
        ECS --> APP[Dnyanarambh Docker Container]
        ASG[EC2 Auto Scaling Group] --> EC2[EC2 Container Instance]
        EC2 -. Hosts .-> APP
    end
    APP --> DB[(MongoDB Atlas)]
    APP --> MAIL[Brevo SMTP]
    ECR[Amazon ECR] --> APP
    SM[AWS Secrets Manager] -. Runtime configuration .-> APP
    APP --> CW[Amazon CloudWatch Logs]
    GL[GitLab CI/CD] --> ECR
    GL --> ECS
    IAM[AWS IAM / OIDC] -. Authentication .-> GL
```

### Infrastructure Highlights

- Custom VPC with public subnets across two Availability Zones, routing and Internet Gateway.
- Application Load Balancer forwarding HTTP traffic to the application on port 3000.
- ECS cluster, task definitions and service using EC2 capacity.
- EC2 Auto Scaling Group configured with minimum 1, desired 1 and maximum 2 instances during normal operation.
- Amazon ECR for container image storage and versioning.
- Terraform-managed infrastructure with reusable configuration.

## ⚙️ DevOps & CI/CD Implementation

The project implements a GitLab CI/CD pipeline for automated production deployments using commit-based Docker image tags.

```mermaid
flowchart LR
    A[Development - master] --> B[Merge Request]
    B --> C[Production - main]
    C --> D[Build Docker Image]
    D --> E[Push to Amazon ECR]
    E --> F[Register ECS Task Revision]
    F --> G[Update ECS Service]
    G --> H[Verify Service Stability]
```

- `master` is used for development and `main` for production deployments.
- Production deployment is triggered by changes to the protected `main` branch.
- GitLab OIDC enables AWS role authentication without storing long-lived AWS access keys in the pipeline.
- Terraform provisions infrastructure, while GitLab CI/CD manages application releases and ECS task revisions.
- ECS service stability and application health are verified after deployment.

## 🔐 Cloud Security & Networking

- AWS IAM roles and scoped deployment permissions.
- AWS Secrets Manager for sensitive application configuration.
- GitLab OIDC-based temporary AWS credentials.
- Security Groups controlling load balancer and application traffic.
- JWT-based authentication, password hashing and role-based application access.
- Network isolation through a dedicated VPC and controlled traffic routing.

**Scope:** The capstone deployment used HTTP on the Application Load Balancer; HTTPS/TLS termination was not implemented in that deployment.

## 📊 Monitoring & Reliability

- Amazon CloudWatch Logs for centralized ECS application logs.
- Application Load Balancer target health checks.
- Backend health endpoint (`/api/health`) for service and database connectivity checks.
- ECS service monitoring and deployment stability verification.
- EC2 Auto Scaling Group for managing container host capacity.

The demonstrated configuration ran one application task on one EC2 instance. Multi-instance high availability and formal load testing were outside the verified deployment scope.

## 🚀 Deployment Journey

| Stage | Deployment Approach |
| --- | --- |
| Initial AWS deployment | Dockerized application on Amazon EC2 |
| Alternative web deployment | Cloudflare Pages frontend, Render backend and MongoDB Atlas |
| Cloud & DevOps capstone | Terraform, GitLab CI/CD, Amazon ECR, ECS on EC2, ALB and CloudWatch |

## 📌 Project Status

- Institutional deployment and real-world usage completed.
- Cloud & DevOps capstone implementation, presentation and demonstration completed.
- AWS capstone infrastructure teardown initiated after the demonstrations to avoid ongoing cloud charges; final cleanup verification is not documented here.
- Application source code and project documentation retained for future development.

## 🔒 Source Code Availability

The application source code remains private due to its institutional purpose. This public repository documents the project's architecture, technology stack, deployment strategy and engineering decisions.

No production credentials, student records, Terraform state files or sensitive configuration values are intended for publication.

## 👨‍💻 Author

**[Sultan Mulani](https://github.com/Sultan-08)**  
Project Creator & Lead Developer

---

*Dnyanarambh — bridging real-world application development with cloud infrastructure and DevOps automation.*
