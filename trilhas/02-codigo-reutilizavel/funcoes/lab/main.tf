variable "projeto" {
  type    = string
  default = "curso"
}
locals {
  nome = format("%s-%s-logs", var.projeto, "dev")
  tags = merge({ Equipe = "plataforma", Ambiente = "padrao" }, { Ambiente = "dev" })
}
output "nome_e_tags_planejados" {
  value = { nome = local.nome, tags = local.tags }
}
