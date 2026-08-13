module "worker5" {

  source = "./modules/vm-module"

  vm_name      = "worker-5"
  machine_type = "e2-micro"
  subnet_name  = "kube-worker-3"
}
