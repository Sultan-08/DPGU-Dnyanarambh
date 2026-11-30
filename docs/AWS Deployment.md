# ☁️ Dnyanarambh — AWS Deployment

This document describes the AWS Cloud & DevOps capstone deployment, which followed the original standalone EC2 implementation.

## 1. Deployment Configuration

| Component | Configuration |
| --- | --- |
| AWS Region | ap-south-1 (Mumbai) |
| Compute | Amazon ECS on EC2 |
| Instance type | t3.small |
| Host OS | ECS-optimized Amazon Linux 2023 |
| EBS | 30 GiB gp3 |
| Auto Scaling | Minimum 1, desired 1, maximum 2 |
| ECS service | One desired application task |
| Load balancer | Application Load Balancer, HTTP port 80 |
| Application port | 3000 |
| Networking | Custom VPC, two public subnets, Internet Gateway |
| Registry | Amazon ECR |
| IaC | Terraform |
| CI/CD | GitLab CI/CD |
| Logging | CloudWatch Logs, seven-day retention |

## 2. Deployment Workflow

```mermaid
flowchart TD
    A[Prepare Application and Dockerfile] --> B[Configure AWS IAM and Secrets Manager]
    B --> C[Provision Infrastructure with Terraform]
    C --> D[Build and Push Docker Image to ECR]
    D --> E[Run ECS Task on EC2]
    E --> F[Connect ALB Target Group]
    F --> G[Configure GitLab OIDC and CI/CD]
    G --> H[Deploy Updated Task Revisions]
    H --> I[Verify Application and CloudWatch Logs]
```

## 3. Infrastructure and Security

Terraform provisions the network, security groups, load balancer, ECR repository, ECS cluster and service, EC2 launch template and Auto Scaling Group, project IAM resources and CloudWatch log group.

Sensitive application settings are maintained in AWS Secrets Manager. GitLab authenticates using OIDC and temporary role credentials. The application uses JWT authentication and password hashing.

The demonstrated deployment used HTTP rather than HTTPS. The database is hosted separately in MongoDB Atlas.

## 4. Deployment Validation

- ECS service reached its desired running task count.
- ALB target health was verified.
- Application homepage and login functionality were tested.
- `/api/health` was used to verify service and database connectivity.
- GitLab deployment pipeline and CloudWatch application logs were verified.

## 5. Deployment History

| Stage | Approach |
| --- | --- |
| Initial AWS deployment | Docker Hub, standalone EC2, Elastic IP, IAM and Secrets Manager |
| Initial automation | GitHub Actions and SSH-based container replacement |
| Alternative web hosting | Cloudflare Pages frontend and Render backend |
| Cloud & DevOps capstone | Terraform, GitLab CI/CD, ECR, ECS on EC2, ALB and CloudWatch |

## 6. Infrastructure Lifecycle

During temporary shutdowns, the ECS desired count and EC2 Auto Scaling capacity were reduced to zero. The ALB was preserved for later demonstrations and could still incur charges.

After the final presentations, infrastructure destruction was initiated. Final cleanup verification is not documented. The source code, documentation and external database were intended to be preserved.

> This is a historical deployment case study, not a guarantee of a currently running endpoint. No production credentials or Terraform state files are included.

[Architecture](Architecture.md) · [CI/CD Flow](CI-CD%20Flow.md) · [README](README.md)
