# AWS Ansible Project

## Project Overview
This project demonstrates the use of Ansible to automatically configure multiple AWS EC2 instances. Terraform was used to provision the infrastructure and Ansible to configure the web servers.

## Architecture
- 1 Ansible Master Server (control node)
- 3 Web Servers (managed nodes)
- Security Group allowing SSH (22) and HTTP (80) traffic

## Tools Used
- Terraform - Infrastructure provisioning
- Ansible - Configuration management
- AWS EC2 - Cloud instances
- Nginx - Web server

## Steps Completed

### 1. Infrastructure Creation
Used Terraform to automatically provision 4 EC2 instances on AWS using Amazon Linux 2023.

### 2. Master Server Setup
Connected via SSH to the Ansible Master Server and installed Ansible using pip3.

### 3. Inventory File
Created an inventory.ini file listing the public IP addresses of the 3 web servers.

### 4. Ansible Installation
Installed Ansible on the Master Server using pip3.

### 5. Playbook Execution
Created and ran a playbook to automatically install and start Nginx on all 3 web servers simultaneously.

## Key Commands
- terraform apply - Provision infrastructure
- ansible-playbook -i inventory.ini playbook.yml - Run playbook
- ansible --version - Verify Ansible installation
- sudo systemctl status nginx - Verify Nginx status

## Key Concepts Learned
- Difference between Terraform and Ansible
- Ansible Master Server vs Managed Nodes
- Inventory files
- YAML Playbooks
- Automated configuration management

## Screenshots
All screenshots are available in the screenshots folder.

## Technologies Used
- Terraform
- Ansible
- AWS EC2
- Amazon Linux 2023
- Nginx
