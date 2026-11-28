# WCD Bank Cloud Architecture

1. Employee requests a contractor VM.
2. GitHub Actions starts the workflow.
3. Terraform validates the infrastructure.
4. Approved Azure authentication enables provisioning.
5. VM is deployed inside a private subnet.
6. Contractor accesses the VM through an approved private access method.

Security requirements:
- Least privilege access
- Private networking
- No public RDP
- Secure credentials
- Monitoring and audit logging
