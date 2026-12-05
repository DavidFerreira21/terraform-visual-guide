variable "ambiente" {
  type    = string
  default = "dev"
}
output "ambiente_efetivo" {
  value = var.ambiente
}
