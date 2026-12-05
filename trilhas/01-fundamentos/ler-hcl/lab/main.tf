terraform {
  required_version = ">= 1.10.0"
}

variable "ambiente" {
  type    = string
  default = "dev"
}

resource "terraform_data" "hcl" {
  input = {
    nome = "tvg-${var.ambiente}"
    tags = {
      Environment = var.ambiente
      ManagedBy   = "terraform"
    }
  }
}
