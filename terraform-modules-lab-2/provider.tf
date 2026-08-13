terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = "ojz-test-acc"
  region  = "asia-south1"
  zone    = "asia-south1-c"
}

provider "google" {
  alias   = "piku"
  project = "ojz-test-acc"
  region  = "us-central1"
  zone    = "us-central1-c"
}
