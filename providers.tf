# providers.tf
# This file tells Terraform how to connect to AWS and GCP
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}


# AWS Provider - connects to your AWS account
provider "aws" {
  region = var.aws_region

  # These tags will automatically apply to ALL AWS resources
  default_tags {
    tags = {
      Environment = "Learning"
      ManagedBy   = "Terraform"
      Project     = "TerraformHandsOn"
      Owner       = "Student"
    }
  }
}

# GCP Provider - connects to your GCP account
provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}
