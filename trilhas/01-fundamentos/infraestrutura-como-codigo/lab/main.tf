terraform {
  required_version = ">= 1.10.0"
}

resource "terraform_data" "intencao" {
  input = {
    Environment = "dev"
    Owner       = "plataforma"
  }
}
