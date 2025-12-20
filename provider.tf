terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.1.1"
    }
  }
}

provider "google" {
  project = "terraformtraining-461819"
  region  = "us-central1"
  zone        = var.zone
  credentials = file(var.credentials_file)
}