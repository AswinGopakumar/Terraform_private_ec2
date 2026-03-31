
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

##  Design Decisions
- Why EC2 is in the private subnet
Placing the EC2 instance in a private subnet prevents direct inbound access from the internet. This reduces the attack surface and follows a security-first approach where access must be explicitly controlled (e.g., via bastion host, VPN, or load balancer).
- Why NAT Gateway is in the public subnet
The NAT Gateway must be able to communicate with the internet, which requires a route through an Internet Gateway. Only public subnets have this route, so the NAT Gateway must reside there to forward outbound traffic from private resources.
- What would be added in a production setup
A production system would introduce high availability, better access control, and scalability. This includes distributing resources across multiple availability zones, adding load balancing, implementing secure access patterns, and managing infrastructure state remotely. 