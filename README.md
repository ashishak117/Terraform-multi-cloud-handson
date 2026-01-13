# Terraform Multi-Cloud Hands-On Project

## What This Project Does
- Creates an EC2 web server on AWS
- Creates a storage bucket on GCP
- Demonstrates real-world Terraform usage

## Resources Created
### AWS
- EC2 Instance (t2.micro - free tier)
- Security Group (firewall rules)

### GCP
- Storage Bucket
- Sample text file

## Commands Used
```bash
terraform init      # Initialize and download providers
terraform plan      # Preview changes
terraform apply     # Create resources
terraform destroy   # Delete everything
```

## Created By
Your Name - Terraform Learning Journey 2026
```

**Save it** (Ctrl + S)

---

## ✅ Your File Structure Should Look Like This:
```
terraform-handson/
├── .gitignore
├── README.md
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── aws-resources.tf
├── gcp-resources.tf
└── outputs.tf