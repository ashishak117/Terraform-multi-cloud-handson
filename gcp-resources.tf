# gcp-resources.tf
# GCP infrastructure resources

# Random ID for unique bucket name
resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# GCP Storage Bucket - like AWS S3
resource "google_storage_bucket" "static_assets" {
  name     = "${var.project_name}-assets-${random_id.bucket_suffix.hex}"
  location = var.gcp_bucket_location

  # Make bucket publicly readable
  uniform_bucket_level_access = true

  # Prevent accidental deletion
  force_destroy = true # Set to true for learning (allows easy cleanup!)

  labels = {
    environment = "learning"
    managed_by  = "terraform"
  }
}

# Upload a sample file to the bucket
resource "google_storage_bucket_object" "sample_file" {
  name    = "hello.txt"
  bucket  = google_storage_bucket.static_assets.name
  content = "YEAHHHH BOIIIII ITS ASHISH HERE!!!! Terraform ROCKS! Updated at ${timestamp()}"

  # Force no caching
  cache_control = "no-cache, no-store, must-revalidate"
}

# Make the bucket publicly accessible
resource "google_storage_bucket_iam_member" "public_read" {
  bucket = google_storage_bucket.static_assets.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}