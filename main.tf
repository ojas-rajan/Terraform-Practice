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

resource "google_compute_instance" "vm1" {
  name         = "gemini"
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = "kube-worker-3"

    access_config {}
  }
}
provider "google" {
  alias   = "ojz"
  project = "ojz-test-acc"
  region  = "asia-south1"
  zone    = "asia-south1-c"
}

resource "google_compute_instance" "vm2" {
  provider     = google.ojz
  name         = "chat-gpt"
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = "ojz-prac-vpc-subnet-1"

    access_config {}
  }
}
provider "google" {
  alias   = "piku"
  project = "ojz-test-acc"
  region  = "us-central1"
  zone    = "us-central1-c"
}

resource "google_compute_instance" "vm3" {
  provider     = google.piku
  name         = "claude"
  machine_type = "e2-medium"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = "vpc2-1"

    access_config {}
  }
}
