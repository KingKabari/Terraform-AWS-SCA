# Task 5 – Deploy EC2 in Custom VPC

## How Terraform Reuses Resources

Terraform allows infrastructure to be reused across related resources by using data sources.  
For example, instead of creating a new VPC, subnet, or security group, I referenced existing ones, as instructed:

- `data "aws_vpc" "existing_vpc"` → references my existing VPC
- `data "aws_subnet" "public_subnet"` → references my existing public subnet
- `data "aws_security_group" "web_sg"` → references my existing security group

This avoids duplication, ensures consistency, and allows multiple resources to share the same infrastructure.

