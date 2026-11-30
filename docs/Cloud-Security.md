# 🔐 Dnyanarambh — Cloud Security

This document describes the identity, access, configuration and application security controls implemented in Dnyanarambh's AWS Cloud & DevOps capstone.

## 1. Security Architecture

```mermaid
flowchart TD
    GL[GitLab CI/CD - Protected main branch] -->|OIDC token| STS[AWS STS]
    STS -->|Temporary credentials| ROLE[IAM Deployment Role]
    ROLE --> ECR[Amazon ECR]
    ROLE --> ECS[Amazon ECS]
    U[Staff and Students] --> ALB[ALB and Security Groups]
    ALB --> APP[Application Container]
    ECS -. Manages .-> APP
    EXEC[ECS Execution Role] --> SM[AWS Secrets Manager]
    SM -. Runtime configuration .-> APP
    EXEC --> ECR
    EXEC --> CW[CloudWatch Logs]
    APP --> AUTH[JWT Authentication and Role Checks]
    AUTH --> DB[(MongoDB Atlas)]
```

## 2. Implemented Security Controls

| Control | Practical implementation |
| --- | --- |
| AWS IAM | Separate ECS task, execution and GitLab deployment roles with scoped permissions. |
| OpenID Connect (OIDC) | GitLab federates with AWS and obtains temporary credentials rather than requiring persistent AWS access keys in the pipeline. |
| IAM trust policy | Restricts the deployment role to the intended GitLab project and production branch. |
| IAM PassRole | Deployment permissions restricted to the required ECS roles and ECS task service. |
| AWS Secrets Manager | Stores database connection settings, JWT signing secret and email credentials separately from source code. |
| Security groups | Control traffic to the ALB and application. |
| MongoDB Atlas IP access | Configured database network access and verified connectivity. |
| JWT | Authenticates application sessions and protected API requests. |
| Password hashing | bcryptjs used for password hashing. |
| Role-based access | Separates staff administration from student access. |
| CORS | Configured allowed browser origins; not a substitute for authentication. |
| Protected production branch | Production deployments restricted to the main branch workflow. |
| CloudWatch Logs | Centralized operational logging with seven-day retention; supports troubleshooting, not a dedicated intrusion detection system. |

## 3. Secure CI/CD Authentication

1. GitLab issues an OIDC identity token for the production job.
2. AWS validates the token against the configured identity provider and role trust policy.
3. AWS STS provides temporary role credentials.
4. The pipeline uses its permitted ECR and ECS operations to deploy the new container revision.
5. ECS uses its execution role to retrieve runtime secrets, pull images and publish logs as configured.

## 4. Security Scope and Limitations

The capstone implemented cloud identity federation, access controls, secret management and application authentication. The public ALB used HTTP, not HTTPS; JWT does not encrypt network traffic. Comprehensive security testing, WAF, private application subnets, automated vulnerability scanning and advanced security monitoring were not demonstrated.

Future improvements include HTTPS using ACM, tighter network isolation, stronger onboarding credentials, secret rotation and automated security testing. No production credentials, tokens, student records or Terraform state are included in this public documentation.

[Networking](Networking.md) · [CI/CD Flow](CI-CD%20Flow.md) · [AWS Deployment](AWS%20Deployment.md) · [README](README.md)
