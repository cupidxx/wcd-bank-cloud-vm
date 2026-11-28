# WCD Bank - Automated Cloud VM Deployment

## Objective
Create a secure contractor virtual machine in Microsoft Azure
using Infrastructure as Code.

## Technologies
- Microsoft Azure
- Terraform
- GitHub
- GitHub Actions

## Infrastructure
- Azure Resource Group
- Virtual Network
- Contractor Subnet
- Network Security Group
- Network Interface
- Windows Virtual Machine

## Security
- Private VM networking
- No public IP
- No direct public RDP access
- Sensitive Terraform variables excluded from Git

## Automation
GitHub Actions provides a manual workflow trigger
to validate Terraform infrastructure.

Actual Azure deployment requires an Azure subscription
and secure authentication.

## Project Status
Proof of concept.
