terraform {
  required_version = ">= 1.10.0"
}

variable "nome" {
  type    = string
  default = "aula-anatomia"
}

resource "terraform_data" "projeto" {
  input = var.nome
}

output "nome" {
  value = terraform_data.projeto.output
}
