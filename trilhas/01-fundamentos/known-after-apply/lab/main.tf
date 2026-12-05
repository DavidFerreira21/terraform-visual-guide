terraform {
  required_version = ">= 1.10.0"
}

resource "terraform_data" "origem" {
  input = "simulate-aws-generated-id"
}

resource "terraform_data" "consumidor" {
  for_each = { primario = terraform_data.origem.id }

  input = {
    ambiente   = "sandbox"
    observacao = null
    origem_id  = each.value
  }
}

output "id_gerado" {
  value = terraform_data.origem.id
}
