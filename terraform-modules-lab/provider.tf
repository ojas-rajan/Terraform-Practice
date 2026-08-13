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
  region  = "asia-south1"
  zone    = "asia-south1-c"
}

