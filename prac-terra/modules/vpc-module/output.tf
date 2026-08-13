output "vpc_name" {
  value = google_compute_network.vpc.name
}

output "subnet_id_1" {
  value = google_compute_subnetwork.subnet1.id
}

output "subnet_id_2" {
  value = google_compute_subnetwork.subnet2.id
}

output "subnet_id_3" {
  value = google_compute_subnetwork.subnet3.id
}

output "subnet_id_4" {
  value = google_compute_subnetwork.subnet4.id
}

output "subnet_id_5" {
  value = google_compute_subnetwork.subnet5.id
}
