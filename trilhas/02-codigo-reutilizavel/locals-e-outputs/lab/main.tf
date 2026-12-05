variable "ambiente" {
  type    = string
  default = "dev"
}
locals {
  nome_bucket = "curso-${var.ambiente}-logs"
}
output "nome_bucket_planejado" {
  value = local.nome_bucket
}
