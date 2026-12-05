module "naming" {
  source  = "../../modules/bucket-naming"
  prefixo = "curso-dev"
}
output "nome" {
  value = module.naming.nome_planejado
}
