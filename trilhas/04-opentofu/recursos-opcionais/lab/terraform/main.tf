variable "ativar" {
  type    = bool
  default = false
}
resource "terraform_data" "exemplo" {
  count = var.ativar ? 1 : 0
  input = "recurso opcional"
}
output "estado" {
  value = length(terraform_data.exemplo) == 0 ? "desligado" : terraform_data.exemplo[0].input
}
