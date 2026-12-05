locals {
  ambientes = [
    { nome = "dev", ativo = true },
    { nome = "prod", ativo = true },
    { nome = "demo", ativo = false },
  ]
  nomes_todos = local.ambientes[*].nome
  tags = {
    for a in local.ambientes : a.nome => (a.nome == "prod" ? "critico" : "padrao")
    if a.ativo
  }
}
output "nomes_todos" {
  value = local.nomes_todos
}
output "classificacao" {
  value = local.tags
}
