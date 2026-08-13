resource "google_compute_firewall" "firewall" {

  name    = var.firewall_name

  network = var.vpc_name

  allow {

    protocol = "tcp"

    ports = var.ports

  }

  source_ranges = var.source_ranges

}
