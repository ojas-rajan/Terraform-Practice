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
  zone    = "us-central1-a"
}

provider "google" {
  alias   = "roi"
  project = "ojz-test-acc"
  region  = "us-central1"
  zone    = "us-central1-a"
}


resource "google_compute_network" "vpc1" {
  name                    = "vpn-test-vpc-project-2"
  auto_create_subnetworks = false
}

resource "google_compute_network" "vpc2" {
  provider                = google.roi
  name                    = "vpn-test-vpc-project-1"
  auto_create_subnetworks = false
}


resource "google_compute_subnetwork" "subnet1" {
  name          = "vpn-test-vpc-project-2-subnet-1"
  ip_cidr_range = "10.0.120.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc1.id
}

resource "google_compute_subnetwork" "subnet2" {
  name          = "vpn-test-vpc-project-2-subnet-2"
  ip_cidr_range = "10.0.140.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc1.id
}

resource "google_compute_subnetwork" "subnet3" {
  provider      = google.roi
  name          = "vpn-test-vpc-project-1-subnet-1"
  ip_cidr_range = "10.0.160.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc2.id
}

resource "google_compute_subnetwork" "subnet4" {
  provider      = google.roi
  name          = "vpn-test-vpc-project-1-subnet-2"
  ip_cidr_range = "10.0.180.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc2.id
}


resource "google_compute_firewall" "allow_ssh_1" {

  name = "allow-ssh-vpc-1"

  network = google_compute_network.vpc1.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_firewall" "allow_ssh_2" {

  name = "allow-ssh-vpc-2"

  network = google_compute_network.vpc2.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_instance" "vm1" {
  name         = "vpn-test-vpc-project-2-vm-1"
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }
  network_interface {
    subnetwork = google_compute_subnetwork.subnet1.id

    access_config {}
  }
}

resource "google_compute_instance" "vm2" {
  name         = "vpn-test-vpc-project-2-vm-2"
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }
  network_interface {
    subnetwork = google_compute_subnetwork.subnet2.id

    access_config {}
  }
}

resource "google_compute_instance" "vm3" {
  provider     = google.roi
  name         = "vpn-test-vpc-project-1-vm-1"
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }
  network_interface {
    subnetwork = google_compute_subnetwork.subnet3.id

    access_config {}
  }
}

resource "google_compute_instance" "vm4" {
  provider     = google.roi
  name         = "vpn-test-vpc-project-1-vm-2"
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }
  network_interface {
    subnetwork = google_compute_subnetwork.subnet4.id

    access_config {}
  }
}
