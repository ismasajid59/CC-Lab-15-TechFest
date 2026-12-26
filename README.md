# Automated Tech Fest Website Deployment on AWS

## Cloud Computing - Lab 15

### Project Overview
This project automates the deployment of a university
Tech Fest website using AWS, Terraform and Ansible.

### Technologies Used
- AWS VPC and EC2
- Amazon S3 Remote State
- Application Load Balancer
- Terraform
- Ansible
- Nginx
- Git and GitHub
- GitHub Actions

### Network Design
The infrastructure uses a VPC with two public subnets
in different availability zones. An internet gateway
and route table provide internet connectivity.

Two Ubuntu EC2 instances host the website.
The load balancer distributes incoming HTTP requests.

### Architecture
Visitor -> Application Load Balancer -> EC2 Servers
Terraform -> AWS Infrastructure
Ansible -> Nginx and Website Configuration
Amazon S3 -> Remote Terraform State

### Web Server Selection
Nginx was selected because it is lightweight,
efficient and easy to configure using Ansible.
A Jinja2 template displays each server's hostname.

### Security Decisions
- External SSH is restricted to the administrator IP.
- HTTP is allowed for website visitors.
- Private SSH keys are excluded from GitHub.
- Terraform state is stored remotely in S3.
- Internal SSH is restricted to the Ansible controller.

### Ansible Controller
Due to local WSL compatibility issues, the first
EC2 instance was used as the Ansible control node.
It configures itself locally and the second server
through private SSH connectivity.

### Deployment
1. Configure AWS credentials and the SSH key.
2. Prepare the S3 remote-state backend.
3. Run terraform init.
4. Run terraform validate.
5. Run terraform plan.
6. Run terraform apply.
7. Install Ansible on the first EC2 instance.
8. Configure internal SSH authentication.
9. Generate inventory using the new Terraform outputs.
10. Copy the playbook and templates to the controller.
11. Run ansible ping.
12. Execute the Ansible playbook.
13. Open the load balancer URL.

### Idempotency
The Ansible playbook is executed twice to verify
that no unnecessary changes are made.
Terraform plan is used to verify infrastructure consistency.

### Extra Feature
GitHub Actions automatically checks Terraform formatting
and validates the infrastructure configuration.

### Cost Management
Small EC2 instances are selected to reduce costs.
Unused infrastructure is removed using terraform destroy.
The remote-state bucket is cleaned up separately.

### Cleanup
Run terraform destroy after completing the demonstration.
Verify that no lab EC2 instances or load balancers remain
running in the AWS console.
