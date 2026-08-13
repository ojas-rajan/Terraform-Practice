module "vpc" {
  source = "./modules/vpc-module"

  vpc_name    = "terra-vpc-1"
  subnet_name = "terra-subnet-1"
  cidr_range  = "10.0.10.0/24"
  region      = "us-central1"
}

module "vm" {
  source = "./modules/vm-module"

  vm_name      = "module-vm-1"
  machine_type = "e2-micro"

  subnet_id = module.vpc.subnet_id

}
