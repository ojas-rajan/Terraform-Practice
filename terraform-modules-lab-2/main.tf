module "mewtwo" {

  source = "./modules"

  vm_name      = "mewtwo"
  machine_type = "e2-micro"
  subnet_name  = "ojz-prac-vpc-subnet-1"

}

module "charizard" {

  source = "./modules"

  providers = {
    google = google.piku
  }

  vm_name      = "charizard"
  machine_type = "e2-medium"
  subnet_name  = "vpc2-1"

}
