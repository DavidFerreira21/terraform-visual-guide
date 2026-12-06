terraform {
  required_providers {
    terraform = {
      source = "terraform.io/builtin/terraform"
    }
  }
}
variable "regioes_configuradas" {
  type    = set(string)
  default = ["sa-east-1", "us-east-1"]
}
variable "regioes_ativas" {
  type    = set(string)
  default = ["sa-east-1", "us-east-1"]
}
provider "terraform" {
  alias    = "por_regiao"
  for_each = var.regioes_configuradas
}
resource "terraform_data" "exemplo" {
  for_each = var.regioes_ativas
  provider = terraform.por_regiao[each.key]
  input    = each.key
}
