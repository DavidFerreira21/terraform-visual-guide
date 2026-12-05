terraform {
  required_version = ">= 1.10.0"
}

resource "terraform_data" "exemplo" {
  input            = "tag-dev"
  triggers_replace = "dev"
}
