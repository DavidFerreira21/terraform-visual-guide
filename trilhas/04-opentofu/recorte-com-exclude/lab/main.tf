resource "terraform_data" "base" {
  input = "base"
}
resource "terraform_data" "app" {
  input = terraform_data.base.id
}
resource "terraform_data" "auditoria" {
  input = "independente"
}
