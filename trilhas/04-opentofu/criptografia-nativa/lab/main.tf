terraform {
  required_version = "~> 1.13.0"
}

resource "terraform_data" "demonstracao" {
  input = "TVG-MARCADOR-FICTICIO-NAO-E-SEGREDO"
}
