# TechCorp Infrastructure Terraform Assessment

## Prerequisites
- Terraform >= 1.0 installed
- AWS CLI configured with valid credentials
- An EC2 key pair named `techcorp-key` (or update variable)
- Your current public IP address

## Setup
1. Clone this repository
2. Copy `terraform.tfvars.example` to `terraform.tfvars`
3. Edit `terraform.tfvars` and set your IP in `my_ip`

## Deploy
```bash
terraform init
terraform plan
terraform apply
```

## Access
- ALB URL: see `load_balancer_dns` output
- Bastion IP: see `bastion_public_ip` output
- SSH to bastion: ssh -i techcorp-key.pem ec2-user@<BASTION_IP>
- SSH to private servers from bastion using password auth

## Cleanup
```terraform destroy```
Type yes to confirm. This deletes everything.
