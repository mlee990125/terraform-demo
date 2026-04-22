terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.29.0"
    }
  }
}

provider "google" {
  project = "data-engineer-bootcamp-494118"
  region  = "us-central1"
}

resource "google_storage_bucket" "demo-bucket" {
  name          = "data-engineer-bootcamp-494118-terra-bucket"
  location      = "US"
  force_destroy = true

  lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "AbortIncompleteMultipartUpload"
    }
  }
}