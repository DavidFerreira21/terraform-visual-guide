module "naming" {
  source  = "../../modules/bucket-naming"
  prefixo = "curso-prod"
}
output "nome" {
  value = module.naming.nome_planejado
}
