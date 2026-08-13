resource "google_compute_network" "vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
}


resource "google_compute_subnetwork" "subnet1" {
  name          = var.subnet_name_1
  ip_cidr_range = var.cidr_range_1
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_subnetwork" "subnet2" {
  name          = var.subnet_name_2
  ip_cidr_range = var.cidr_range_2
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_subnetwork" "subnet3" {
  name          = var.subnet_name_3
  ip_cidr_range = var.cidr_range_3
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_subnetwork" "subnet4" {
  name          = var.subnet_name_4
  ip_cidr_range = var.cidr_range_4
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_subnetwork" "subnet5" {
  name          = var.subnet_name_5
  ip_cidr_range = var.cidr_range_5
  region        = var.region
  network       = google_compute_network.vpc.id
}
