# 🌐 Dnyanarambh — Networking

This document describes networking implemented during the AWS Cloud & DevOps capstone, rather than a proposed production network.

## 1. Network Architecture

```mermaid
flowchart TD
    U[Staff and Students] -->|HTTP 80| ALB
    subgraph VPC[Custom AWS VPC]
        IGW[Internet Gateway]
        RT[Public Route Tables]
        subgraph SUB[Two Public Subnets across Availability Zones]
            ALB[Application Load Balancer]
            TG[Target Group]
            HOST[EC2 ECS Container Host]
            APP[Application Container]
            ALB --> TG
            TG -->|Application port 3000| APP
            HOST -. Hosts .-> APP
        end
        RT -. Internet route .-> IGW
        SUB -. Associated routing .-> RT
    end
    APP --> DB[(MongoDB Atlas)]
    APP --> MAIL[Brevo SMTP]
```

The diagram is logical: the ALB spans two public subnets, while the demonstrated deployment ran one ECS task on one EC2 instance. It does not imply that application instances ran in both Availability Zones.

## 2. Networking Implementation

| Component | Practical usage |
| --- | --- |
| Amazon VPC | Dedicated virtual network for the AWS deployment. |
| Public subnets | Two subnets across Availability Zones for the load-balanced architecture. |
| Internet Gateway | Internet connectivity for the VPC. |
| Route tables | Public subnet routing through the Internet Gateway. |
| Security groups | Control network traffic to the load balancer and application. |
| Application Load Balancer | Public HTTP entry point on port 80. |
| Target group | Forward application traffic to port 3000 and monitor target health. |
| ECS on EC2 | Containerized application running on EC2-backed capacity. |
| MongoDB Atlas network access | Configured IP whitelisting and verified database connectivity. |
| Elastic IP | Used in the earlier standalone EC2 deployment, not the final ALB-based architecture. |

## 3. Request Flow

1. A user accesses the application through the ALB DNS endpoint.
2. The ALB forwards requests to a healthy application target.
3. Express serves the frontend and processes API requests.
4. The backend communicates with MongoDB Atlas and the external SMTP service as required.
5. Responses return through the load balancer to the user.

## 4. Networking Validation and Troubleshooting

- Verified ALB target health and ECS service availability.
- Tested application access and the `/api/health` endpoint.
- Resolved MongoDB Atlas connectivity and IP access configuration issues.
- Corrected Docker networking and frontend API URL issues.
- Configured CORS allowed origins at the application layer (not a network firewall).
- Provisioned networking resources using Terraform.

## 5. Scope and Future Improvements

The demonstrated capstone used public subnets and HTTP. Private application subnets, HTTPS termination, custom DNS and multi-instance high availability remain future improvements. Exact security group rules and live infrastructure identifiers are not published here.

[Cloud Security](Cloud-Security.md) · [Architecture](Architecture.md) · [AWS Deployment](AWS%20Deployment.md) · [README](README.md)
