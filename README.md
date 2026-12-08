# AWS Infrastructure with Terraform

Modular **Terraform** configuration for provisioning and managing scalable **Amazon Web Services (AWS)** infrastructure using Infrastructure as Code (IaC) best practices.

## Repository Structure

├── modules/               # Reusable Terraform child modules
├── main.tf                # Root module invoking child modules and resources
├── variables.tf           # Input variable declarations
├── output.tf              # Exported resource outputs
├── providers.tf           # AWS provider configuration and version constraints
└── .terraform.lock.hcl    # Dependency lock file for consistent provider
