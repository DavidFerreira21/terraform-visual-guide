terraform {
  required_version = ">= 1.6.0, < 2.0.0"
}

variable "ambiente" {
  type    = string
  default = "sandbox"
}

resource "terraform_data" "intencao" {
  input = "pagamentos-${var.ambiente}"
}

output "nome" {
  value = terraform_data.intencao.input
}

output "id_da_intencao" {
  value = terraform_data.intencao.id
}
