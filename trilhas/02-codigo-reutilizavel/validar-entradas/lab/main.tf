variable "ambiente" {
  type = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.ambiente)
    error_message = "Informe dev, staging ou prod."
  }
}
output "ambiente" {
  value = var.ambiente
}
