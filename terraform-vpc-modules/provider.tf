terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = "kubernetes-trial-499104"
  region  = "us-central1"
  zone    = "us-central1-b"
}
