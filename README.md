# Terraform AWS Infrastructure Assignment
**Student Name:** Kabari
**Learning Track:** DevOps

## Project Overview
This repository contains a multi-task assignment demonstrating Infrastructure as Code (IaC) using Terraform to provision AWS resources.

## Project Structure
Each task is contained in its own directory with its own configuration and documentation:

1. **[Task-1-EC2](./Task-1-EC2):** Provisioning a standalone EC2 instance (t3.micro) with specific tags.
2. **[Task-2-S3](./Task-2-S3):** Creating a globally unique S3 bucket with versioning enabled for backups.
3. **[Task-3-SecurityGroup](./Task-3-SecurityGroup):** Building a firewall to allow HTTP (80) and restricted SSH (22) access.
4. **[Task-4-VPC](./Task-4-VPC):** Provisioning a custom VPC network, including subnets, an Internet Gateway, and route tables.
5. **[Task-5-AppDeployment](./Task-5-AppDeployment):** (Current) Deploying an EC2 instance inside the custom VPC created in Task 4.

## How to Run
1. Navigate to any task folder.
2. Initialize: \`terraform init\`
3. Review: \`terraform plan\`
4. Deploy: \`terraform apply -auto-approve\`
5. Cleanup: \`terraform destroy -auto-approve\`
