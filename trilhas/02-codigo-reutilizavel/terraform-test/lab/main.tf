variable "prefixo" {
  type = string
  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.prefixo))
    error_message = "Informe 3 a 20 caracteres minúsculos, dígitos ou hífens."
  }
}
output "nome_planejado" {
  value = "${var.prefixo}-logs"
}
