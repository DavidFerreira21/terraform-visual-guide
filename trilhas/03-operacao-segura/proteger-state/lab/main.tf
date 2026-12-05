terraform {
  required_version = ">= 1.11.0, < 2.0.0"
}
variable "example" {
  type      = string
  sensitive = true
  default   = "EXEMPLO-FICTICIO-DA-TRILHA"
}

resource "terraform_data" "lab" {
  input = var.example
}

output "value" {
  value     = terraform_data.lab.output
  sensitive = true
}
