module "vm" {
  source   = "git@github.com:awfake/infra.git//modules/onprem-vm?ref=main"
  name     = "ri-www-dev"
  template = "nixos"
  cores    = 1
  memory   = 4096
  disk     = 20
}

module "app" {
  source  = "git@github.com:awfake/infra.git//modules/composed-app?ref=main"
  name    = "ri-www"
  host    = module.vm.connection
  compose = "${path.root}/compose.yml"
}
