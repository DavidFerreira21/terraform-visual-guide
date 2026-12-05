variable "nomes" {
  type    = list(string)
  default = ["api", "jobs", "web"]
}
resource "terraform_data" "por_indice" {
  count = length(var.nomes)
  input = var.nomes[count.index]
}
resource "terraform_data" "por_chave" {
  for_each = toset(var.nomes)
  input    = each.key
}
