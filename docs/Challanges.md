# 🚧 Dnyanarambh --- Challenges & Lessons Learned

This document highlights the technical challenges encountered during the development, institutional deployment, and Cloud & DevOps implementation of Dnyanarambh.

## Challenges Solved

### Application Development & Containerization

  ------------------------------------------------------------------------------------------------------------------------------------------------------
  Challenge                                        Solution
  ------------------------------------------------ -----------------------------------------------------------------------------------------------------
  MongoDB Atlas connectivity and IP whitelisting   Configured database network access and verified application connectivity.

  Docker image optimization                        Used a multi-stage Docker build to package the frontend and backend into a single deployable image.

  Docker networking and CORS                       Configured allowed origins and corrected frontend API URL handling.

  Environment variable management                  Managed runtime configuration separately from application code.

  Email delivery                                   Corrected SMTP sender configuration and verified email functionality.
  ------------------------------------------------------------------------------------------------------------------------------------------------------

### AWS Cloud Infrastructure & Security

  -------------------------------------------------------------------------------------------------------------------------------------------------
  Challenge                           Solution
  ----------------------------------- -------------------------------------------------------------------------------------------------------------
  EC2 networking and public access    Configured VPC, subnets, routing, security groups and, in the initial deployment, an Elastic IP.

  IAM roles and permissions           Configured ECS task and execution roles and deployment permissions.

  Secret management                   Integrated AWS Secrets Manager for sensitive application configuration.

  Terraform provisioning              Resolved resource naming and dependency issues while provisioning ECS, EC2 Auto Scaling and load balancing.

  ECS service availability            Verified task scheduling, ALB target health and application health checks.

  Temporary infrastructure shutdown   Scaled ECS tasks and EC2 capacity down and restored them when needed.
  -------------------------------------------------------------------------------------------------------------------------------------------------

### CI/CD & Operational Troubleshooting

  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Challenge                           Solution
  ----------------------------------- --------------------------------------------------------------------------------------------------------------------------------------------
  Production deployment control       Used development (`master`) and production (`main`) branches with merge-based deployment.

  Secure GitLab authentication        Configured OIDC federation to obtain temporary AWS credentials.

  Pipeline failures                   Debugged workflow rules and deployment commands and verified successful pipeline execution.

  ECS task definition revisions       Preserved CI/CD-managed deployments using Terraform lifecycle configuration and updated runtime configuration through a new task revision.

  CloudWatch logging                  Configured the `awslogs` driver and a dedicated log group.

  Windows Git Bash path conversion    Disabled automatic path conversion when passing CloudWatch log group names to AWS CLI.

  Infrastructure teardown             Identified non-empty ECR repositories as a deletion blocker and established a cleanup procedure. Final cleanup has not been confirmed.
  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## 📚 Lessons Learned

-   Building optimized Docker images and managing container lifecycles.
-   Deploying and operating applications using Amazon EC2, ECS and ECR.
-   Provisioning repeatable cloud infrastructure with Terraform.
-   Automating production deployments using GitLab CI/CD.
-   Applying IAM, OIDC and secure secret management practices.
-   Designing cloud networks, security groups and load-balanced services.
-   Troubleshooting Linux, application connectivity, pipeline failures and deployment issues.
-   Using CloudWatch logs and health checks for operational verification.
-   Managing infrastructure costs through capacity control and planned resource cleanup.
-   Supporting a real-world institutional application from development to deployment.

------------------------------------------------------------------------

[Back to README](README.md) · [Architecture](Architecture.md) · [Future Goals](Future%20Goals.md)
