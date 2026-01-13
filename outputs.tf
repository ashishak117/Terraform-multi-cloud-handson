# outputs.tf
# Values to display after Terraform finishes

# AWS Outputs
output "aws_instance_public_ip" {
  description = "Public IP address of the AWS EC2 instance"
  value       = aws_instance.web_server.public_ip
}

output "aws_instance_public_dns" {
  description = "Public DNS name of the AWS EC2 isntance"
  value       = aws_instance.web_server.public_dns
}

output "website_url" {
  description = "URL to access the website"
  value       = "httP://${aws_instance.web_server.public_ip}"
}

# GCP Outputs
output "gcp_bucket_name" {
  description = "Name of the GCP storage bucket"
  value       = google_storage_bucket.static_assets.name
}

output "gcp_bucket_url" {
  description = "URL of the GCP storage bucket"
  value       = google_storage_bucket.static_assets.url
}

output "sample_file_url" {
  description = "Public URL to access the sample file"
  value       = "https://storage.googleapis.com/${google_storage_bucket.static_assets.name}/hello.txt"
}

