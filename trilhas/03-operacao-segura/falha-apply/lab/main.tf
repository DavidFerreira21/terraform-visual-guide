terraform {
  required_version = ">= 1.11.0, < 2.0.0"
}

resource "terraform_data" "first" {
  input = "completed-first"
}

resource "terraform_data" "second" {
  input = terraform_data.first.output

  provisioner "local-exec" {
    command = "echo failure-for-this-lab; exit 1"
  }
}
