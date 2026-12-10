module "vm" {
  source   = "git@github.com:awfake/infra.git//modules/onprem-vm?ref=main"
  template = "nixos"
  ip       = "192.168.1.50"
  cores    = 1
  memory   = 4096
  disk     = 20
}

module "app" {
  source  = "git@github.com:awfake/infra.git//modules/composed-app?ref=main"
  host    = module.vm.connection
  compose = "${path.root}/compose.yml"
}
