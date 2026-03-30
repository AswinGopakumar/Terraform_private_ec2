
# Deploying a private instance inside a VPC

This is a sample project that  I created for Learning Terraform
## Overview
This Terraform project provisions a basic AWS networking setup with:

- A custom VPC
- One public subnet
- One private subnet
- Internet Gateway for public access
- NAT Gateway for private subnet outbound access
- Route tables and associations
- Security group for private EC2 instance
- EC2 instance deployed in the private subnet

## Usage
- Initialize Terraform
`terraform init`
- Validate Configuration
`terraform validate`
- Preview Changes
`terraform plan`
- Apply Infrastructure
`terraform apply`
- Destroy Infrastructure
`terraform destroy`

##  Notes
1. Why does the NAT Gateway go in the public subnet?

A) It needs a path to the internet via the IGW. That path only exists in the public subnet's route table.

2. State in Terraform: 
A file that maps your config to real-world resources. Terraform uses it to know what exists, what changed, and what to create/destroy.

3.  What happens if you rename a resource local name in Terraform?
A) Terraform destroys the old resource and creates a new one. It does not rename in place.

4. What is depends_on for?
A) Explicit dependency declaration for cases where Terraform can't infer the dependency automatically from resource references.