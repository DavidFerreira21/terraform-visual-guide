variable "ambiente" {
  type    = string
  default = "dev"
}
variable "tags" {
  type    = map(string)
  default = {}
}
variable "garantia_esperada" {
  type    = string
  default = "curso-logs"
}
resource "terraform_data" "bucket" {
  input = "curso-logs"
  lifecycle {
    precondition {
      condition     = contains(["dev", "qa"], var.ambiente)
      error_message = "Use apenas dev ou qa neste lab."
    }
    postcondition {
      condition     = self.output == var.garantia_esperada
      error_message = "O identificador produzido não é o esperado."
    }
  }
}
check "tag_recomendada" {
  assert {
    condition     = contains(keys(var.tags), "Equipe")
    error_message = "A tag Equipe ajuda a identificar o responsável."
  }
}
