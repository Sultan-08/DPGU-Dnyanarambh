# 🔄 Dnyanarambh — CI/CD Flow

The capstone uses GitLab CI/CD to automate application releases to Amazon ECS on EC2. Terraform manages the underlying infrastructure separately.

## Branching Strategy

- `master`: development and testing.
- `main`: protected production branch.
- Changes are merged from `master` into `main` through a merge request.
- Production deployments run only on `main`.

## Production Pipeline

```mermaid
flowchart TD
    A[Local Development] --> B[Push to master]
    B --> C[Test and Review Changes]
    C --> D[Merge Request]
    D --> E[Protected main Branch]
    E --> F[GitLab CI/CD Pipeline]
    F --> G[Authenticate to AWS using OIDC]
    G --> H[Build Docker Image]
    H --> I[Push Commit-tagged Image to Amazon ECR]
    I --> J[Read Current ECS Task Definition]
    J --> K[Update Image and Register New Task Revision]
    K --> L[Update ECS Service]
    L --> M[Wait for Service Stability]
    M --> N[Verify Deployed Task Revision]
    N --> O[Application Release]
```

## Pipeline Implementation

| Step | Implementation |
| --- | --- |
| Authentication | GitLab OIDC and temporary AWS role credentials |
| Build | Multi-stage Docker build using Docker-in-Docker |
| Registry | Amazon ECR with commit SHA image tags |
| Task definition | Clone the current ECS task definition and update the image and logging configuration |
| Deployment | Register a new revision and update the existing ECS service |
| Verification | Wait for ECS service stability and check the deployed task definition |

Application configuration is retained from the current task definition, including Secrets Manager references. CloudWatch receives container logs. ALB target health and the application health endpoint provide additional operational checks.

Terraform's ECS service configuration ignores task-definition changes so that subsequent infrastructure operations do not intentionally revert CI/CD-managed releases.

## Earlier Deployment Workflow

The original implementation used GitHub Actions, Docker Hub and SSH-based deployment to a standalone EC2 instance. A startup script retrieved secrets and replaced the running container. This was superseded for the capstone by GitLab CI/CD, ECR and ECS-managed deployments.

> The production pipeline was demonstrated successfully. Automated unit and integration testing were not established as comprehensive pipeline gates.

[Architecture](Architecture.md) · [AWS Deployment](AWS%20Deployment.md) · [Technology Stack](Tech-Stack.md) · [README](README.md)
