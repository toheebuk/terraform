# AWS EKS & VPC Infrastructure with Terraform

Declarative **Terraform** configuration for provisioning a production-ready **Amazon EKS (Kubernetes)** cluster and custom **AWS VPC** networking infrastructure.

## Repository Structure
├── vpc.tf                 # Custom VPC, public/private subnets, NAT/Internet Gateways, and routing
├── eks-cluster.tf         # AWS EKS cluster, managed node groups, and required IAM roles
├── providers.tf           # AWS provider configuration and version constraints
└── .terraform.lock.hcl    # Dependency lock file for consistent provider versions
