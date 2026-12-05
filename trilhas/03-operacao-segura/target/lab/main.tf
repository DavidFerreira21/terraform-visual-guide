terraform {
  required_version = ">= 1.11.0, < 2.0.0"
}

resource "terraform_data" "base" {
  input = "dependency"
}

resource "terraform_data" "app" {
  input = terraform_data.base.output
}

resource "terraform_data" "independent" {
  input = "other"
}
