# Automated Tech Fest Website Deployment on AWS

## Cloud Computing Lab 15

## Objective
Automate the deployment of a university Tech Fest website
using Terraform and Ansible.

## Network Design
- Region: us-east-1
- VPC CIDR: 10.0.0.0/16
- Public Subnet 1: 10.0.1.0/24
- Public Subnet 2: 10.0.2.0/24
- Two different availability zones
- Internet Gateway and public route table

Two public subnets provide internet connectivity and
distribution across availability zones.

## Web Server
Nginx is selected because it is lightweight and efficient.
Ansible templates will deploy the website with the
hostname of each server.

## Load Balancing
An AWS Application Load Balancer distributes incoming
HTTP requests between two Ubuntu EC2 instances.

## Security and Cost Management
- SSH restricted to administrator IP address.
- HTTP allowed from anywhere.
- Private SSH keys stored locally.
- Terraform state stored in a private S3 bucket.
- Small EC2 instances used to reduce cost.
- Resources tagged for identification.
- Infrastructure destroyed after evaluation.

## Extra Feature
GitHub Actions workflow for automatic Terraform validation.

## Technologies
AWS, Terraform, Ansible, Ubuntu, Nginx and GitHub.
