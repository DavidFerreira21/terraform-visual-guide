variable "ativar" {
  type    = bool
  default = false
}
resource "terraform_data" "exemplo" {
  input = "recurso opcional"
  lifecycle {
    enabled = var.ativar
  }
}
output "estado" {
  value = terraform_data.exemplo == null ? "desligado" : terraform_data.exemplo.input
}
