# variables.tf
# This file defines all the variables we can customize

# AWS Configuration

variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "aws_instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "project_name" {
  description = "Name of the project (used for resource naming)"
  type        = string
  default     = "terraform-handson"
}

# GCP Configuration
variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region where resources will be created"
  type        = string
  default     = "asia-south1"
}

variable "gcp_bucket_location" {
  description = "Location for GCP storage bucket"
  type        = string
  default     = "ASIA"
}