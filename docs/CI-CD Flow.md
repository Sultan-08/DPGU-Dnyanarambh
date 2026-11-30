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
    A([Start]) --> B[Develop and Test Application Locally]
    B --> C[Commit and Push to GitLab master]
    C --> D[Create Merge Request: master to main]
    D --> E{Merge Request Approved and Merged?}
    E -->|Yes| F[GitLab CI/CD Pipeline Triggered]
    F --> G[Authenticate with AWS Using OIDC]
    G --> H[Build Docker Image]
    H --> I{Docker Build Successful?}
    I -->|Yes| J[Tag Image with Git Commit SHA]
    J --> K[Push Docker Image to Amazon ECR]
    K --> L[Clone Current ECS Task Definition]
    L --> M[Update Image and Register New Task Revision]
    M --> N[Update Amazon ECS Service]
    N --> O{ECS Deployment Stable?}
    O -->|Yes| P{Expected Task Revision Running?}
    P -->|Yes| Q[Access Website Through AWS ALB]
    Q --> R[Verify ALB Health and Application Database Connection]
    R --> S{Application Healthy?}
    S -->|Yes| T([End])
    E -->|No| X[Fix Issues and Update Code]
    I -->|No| X
    O -->|No| Y[Investigate Deployment Failure]
    P -->|No| Y
    S -->|No| Y
    Y --> X
    X -.-> B

    classDef terminal fill:#dcfce7,stroke:#16a34a,color:#166534;
    classDef decision fill:#fef3c7,stroke:#d97706,color:#92400e;
    classDef process fill:#dbeafe,stroke:#2563eb,color:#1e40af;
    class A,T terminal;
    class E,I,O,P,S decision;
    class B,C,D,F,G,H,J,K,L,M,N,Q,R,X,Y process;
```

The decision branches represent the operational workflow, including manual review, troubleshooting and post-deployment health checks. They are not all automated GitLab pipeline gates. The dotted return arrow represents a new development and deployment attempt.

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
