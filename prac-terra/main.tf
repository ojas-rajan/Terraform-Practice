locals {

  vm_names = [
    "module-vm-1",
    "module-vm-2",
    "module-vm-3",
    "module-vm-4",
    "module-vm-5"
  ]

  subnet_ids = [
    module.vpc.subnet_id_1,
    module.vpc.subnet_id_2,
    module.vpc.subnet_id_3,
    module.vpc.subnet_id_4,
    module.vpc.subnet_id_5
  ]

  machine_types = [
    "e2-medium",
    "e2-micro",
    "e2-small",
    "e2-micro",
    "e2-medium"
  ]
}

module "vpc" {

  source = "./modules/vpc-module"

  vpc_name = "terra-vpc-1"

  subnet_name_1 = "subnet-1"
  subnet_name_2 = "subnet-2"
  subnet_name_3 = "subnet-3"
  subnet_name_4 = "subnet-4"
  subnet_name_5 = "subnet-5"

  cidr_range_1 = "10.0.1.0/24"
  cidr_range_2 = "10.0.2.0/24"
  cidr_range_3 = "10.0.3.0/24"
  cidr_range_4 = "10.0.4.0/24"
  cidr_range_5 = "10.0.5.0/24"

  region = "us-central1"
}


module "firewall" {

  source = "./modules/firewall-module"

  firewall_name = "allow-ssh"

  vpc_name = module.vpc.vpc_name

  ports = ["22"]

  source_ranges = ["0.0.0.0/0"]

}


module "vm" {

  count = 5

  source = "./modules/vm-module"

  vm_name      = local.vm_names[count.index]
  machine_type = local.machine_types[count.index]

  subnet_id = local.subnet_ids[count.index]
}
