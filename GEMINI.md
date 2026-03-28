# GEMINI.md - Project Context: terraform-practice

## Project Overview
This is a Terraform project focused on practicing and deploying basic AWS networking infrastructure. It sets up a foundational Virtual Private Cloud (VPC) environment with both public and private networking components.

### Core Technologies
- **Terraform:** Infrastructure as Code (IaC) tool for provisioning resources.
- **AWS:** Cloud provider used for all infrastructure.
- **Provider:** `hashicorp/aws` (~> 5.0).

### Architecture Summary
The infrastructure defined in `main.tf` includes:
- **VPC:** A primary network container (`10.0.0.0/16` by default).
- **Subnets:**
    - **Public Subnet:** Accessible via the Internet Gateway.
    - **Private Subnet:** Isolated from direct internet access.
- **Internet Gateway (IGW):** Enables internet communication for the public subnet.
- **Route Table:** Specifically for the public subnet, routing all outbound traffic (`0.0.0.0/0`) to the IGW.
- **Security Group:** A "web-sg" allowing inbound HTTP (80) and SSH (22) traffic from anywhere, and all outbound traffic.

## Building and Running
As this is a Terraform project, standard CLI commands apply. Ensure you have AWS credentials configured in your environment.

| Task | Command |
| :--- | :--- |
| **Initialize** | `terraform init` |
| **Plan Changes** | `terraform plan` |
| **Apply Changes** | `terraform apply` |
| **Destroy Infrastructure** | `terraform destroy` |
| **Validate Configuration** | `terraform validate` |
| **Format Code** | `terraform fmt` |

## Development Conventions
- **Variable Management:**
    - `variables.tf`: Contains all variable declarations and default values.
    - `terraform.tfvars`: Used for environment-specific variable assignments (currently set to "Practice" environment in `eu-west-2`).
- **Naming:** Resources are tagged with a consistent naming convention (e.g., `my-terraform-vpc`, `my-terraform-public-subnet`).
- **State Management:** Local state files (`terraform.tfstate`) are present in the directory. **Note:** In a production environment, these should be moved to a remote backend (like S3 with DynamoDB locking).
