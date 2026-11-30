# 🚀 Dnyanarambh --- Future Goals

This roadmap builds on the completed institutional application and the AWS Cloud & DevOps capstone implementation. It distinguishes demonstrated capabilities from proposed improvements.

## ✅ Achievements So Far

-   Dockerized full-stack application and cloud deployment.
-   Initial EC2 deployment with GitHub Actions and Docker Hub.
-   Terraform-based AWS infrastructure provisioning.
-   Amazon ECS on EC2 and Amazon ECR integration.
-   GitLab CI/CD with OIDC-based AWS authentication.
-   Application Load Balancer and EC2 Auto Scaling Group configuration.
-   AWS Secrets Manager and IAM-based access control.
-   CloudWatch application logging and health-check verification.

Auto Scaling was configured with a capacity range of one to two EC2 instances during normal operation; production-scale elasticity and high availability have not been demonstrated.

## 🔐 Security & Networking

-   [ ] Enable HTTPS using AWS Certificate Manager (ACM) and an ALB HTTPS listener.
-   [ ] Configure a custom domain using Amazon Route 53 or an existing DNS provider.
-   [ ] Strengthen authentication, including replacing phone-number-based default passwords with secure onboarding credentials.
-   [ ] Review IAM least-privilege permissions and implement periodic secret rotation where appropriate.
-   [ ] Evaluate AWS WAF and private application subnets for a future production deployment.

## ☁️ Cloud Infrastructure & Reliability

-   [ ] Implement and validate ECS service auto scaling based on workload metrics.
-   [ ] Evaluate multi-instance and multi-AZ task placement for higher availability.
-   [ ] Conduct load and stress testing for expected student traffic.
-   [ ] Establish backup, recovery and disaster recovery procedures.
-   [ ] Evaluate remote Terraform state storage with encryption, access control and state locking.

## 🔄 DevOps & Monitoring

-   [ ] Extend GitLab CI/CD with automated unit, integration and security tests.
-   [ ] Add deployment rollback procedures and automated post-deployment verification.
-   [ ] Configure CloudWatch dashboards, alarms and SNS notifications.
-   [ ] Introduce structured application logging and operational metrics.
-   [ ] Monitor cloud expenditure and optimize infrastructure costs.

## ⚡ Application & Student Experience

-   [ ] Evaluate Redis caching for frequently accessed data.
-   [ ] Introduce automated event reminders and a notification service.
-   [ ] Develop attendance analytics and administrative reporting with appropriate student-data privacy controls.
-   [ ] Improve accessibility, mobile usability and application performance.

## 🎯 Long-Term Vision

Evolve Dnyanarambh into a secure, reliable, scalable and reusable institutional platform that simplifies student induction management across academic years.

> These items are proposed enhancements, not claims of completed implementation. Future AWS deployments should be evaluated against institutional requirements and available budget.

------------------------------------------------------------------------

[Back to README](README.md) · [Architecture](Architecture.md) · [Challenges](Challanges.md)
