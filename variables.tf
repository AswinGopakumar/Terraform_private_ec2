variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type = string
  default = "10.0.0.0/16"
}

variable "region" {
  description = "AWS region to deploy resources"
  type = string
  default = "us-east-1"
}

variable "vpc_ec2" {
  description = "Project name for tagging resources"
  type = string
  default = "vpc_ec2"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type = string
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type = string
  default = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "Availability zone for the subnets"
  type = string
  default = "us-east-1a"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2 us-east-1
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}