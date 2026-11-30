# 🏗️ Dnyanarambh — System Architecture

Dnyanarambh is a full-stack student induction management platform. The capstone packages the React frontend and Express backend into a single Docker container running on Amazon ECS with EC2-backed capacity.

## 1. Application Architecture

```mermaid
flowchart TD
    U[Staff and Students] --> UI[React and Vite Frontend]
    UI --> API[Express REST API]
    API --> AUTH[JWT Authentication and Role Checks]
    AUTH --> LOGIC[Protected Application Operations]
    LOGIC --> DB[(MongoDB Atlas)]
    LOGIC --> MAIL[Brevo SMTP via Nodemailer]
```

The API manages student registration, authentication, event scheduling and program-specific access. MongoDB Atlas stores application data; email onboarding uses Brevo SMTP.

## 2. AWS Cloud Architecture

```mermaid
flowchart TD
    U[Users] --> ALB
    subgraph VPC["AWS VPC - Two Public Subnets"]
        ALB[Application Load Balancer - HTTP 80] --> TG[Target Group - Port 3000]
        TG --> APP[Dnyanarambh Docker Container]
        ECS[Amazon ECS Cluster and Service] -. Manages .-> APP
        ASG[EC2 Auto Scaling Group] --> EC2[EC2 Container Instance]
        EC2 -. Hosts .-> APP
    end
    ECR[Amazon ECR] -. Image Pull .-> APP
    SM[AWS Secrets Manager] -. Runtime Configuration .-> APP
    APP --> DB[(MongoDB Atlas)]
    APP --> MAIL[Brevo SMTP]
    APP --> CW[Amazon CloudWatch Logs]
    GL[GitLab CI/CD] --> ECR
    GL --> ECS
    IAM[AWS IAM and OIDC] -. Authorizes .-> GL
    TF[Terraform] -. Provisions .-> VPC
```

## 3. Infrastructure Components

| Component | Responsibility |
| --- | --- |
| VPC and public subnets | Dedicated network across two Availability Zones |
| Internet Gateway and route tables | Internet connectivity and routing |
| Security Groups | Control ALB and application traffic |
| ALB and target group | Route requests and check target health |
| ECS | Manage container tasks and application releases |
| EC2 and Auto Scaling | Provide container host capacity |
| EBS | Persistent block storage for the EC2 host |
| ECR | Store versioned Docker images |
| IAM and Secrets Manager | Access control and sensitive runtime configuration |
| CloudWatch | Centralized container logging |
| Terraform | Infrastructure provisioning and lifecycle management |

## 4. Deployment Scope

The demonstrated configuration used one running ECS task on one EC2 instance, with an Auto Scaling Group configured for one to two instances during normal operation. The ALB used HTTP; TLS termination and multi-instance high availability were not demonstrated.

The earlier standalone EC2 deployment used Docker Hub and an Elastic IP. The later capstone uses ECR and an ALB instead.

[CI/CD Flow](CI-CD%20Flow.md) · [AWS Deployment](AWS%20Deployment.md) · [README](README.md)
