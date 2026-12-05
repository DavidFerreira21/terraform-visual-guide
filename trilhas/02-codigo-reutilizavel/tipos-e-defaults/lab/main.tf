variable "config" {
  type = object({
    prefixo = string
    regioes = optional(set(string), ["us-east-1"])
    tags    = optional(map(string), {})
  })
  default = { prefixo = "lab" }
}
output "config_normalizada" {
  value = var.config
}
