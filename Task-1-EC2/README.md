
# Task 1: Provision an EC2 Instance

## Technical Explanations
*   **Provider:** The AWS provider is a plugin that allows Terraform to communicate with the AWS API to manage resources in the 'us-east-1' region.
*   **Resource:** The 'aws_instance' resource defines the specific virtual server (EC2) to be created, including its AMI and instance type.
*   **Tags:** Tags like 'Name' and 'Environment' are metadata labels used to organize resources and track ownership (Student: Kabari).

## Troubleshooting: Why I used t3.micro
During the 'terraform apply' phase, I encountered an **InvalidParameterCombination** error stating that 't2.micro' was not eligible for the Free Tier in my specific account/zone. 
**Solution:** I updated the instance type to **t3.micro**, which is the current generation low-cost instance. It is fully Free Tier eligible and resolved the provisioning error.

