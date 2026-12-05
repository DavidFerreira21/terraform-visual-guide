variable "prefixo" {
  type = string
}
variable "tags" {
  type    = map(string)
  default = {}
}
resource "terraform_data" "bucket_simulado" {
  input = { prefixo = var.prefixo, tags = var.tags }
}
output "nome_planejado" {
  value = "${var.prefixo}-logs"
}
