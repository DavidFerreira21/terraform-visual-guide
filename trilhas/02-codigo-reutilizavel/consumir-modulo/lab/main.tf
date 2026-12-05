module "dev" {
  source  = "./modules/bucket-naming"
  prefixo = "curso-dev"
}
module "qa" {
  source  = "./modules/bucket-naming"
  prefixo = "curso-qa"
}
output "nomes" {
  value = { dev = module.dev.nome_planejado, qa = module.qa.nome_planejado }
}
