terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.100, < 7.0"
    }
  }
}
provider "aws" {
  region = "us-east-1"
}
provider "aws" {
  alias  = "oeste"
  region = "us-west-2"
}
module "leste" {
  source  = "./modules/bucket"
  prefixo = "tvg-leste-"
}
module "oeste" {
  source  = "./modules/bucket"
  prefixo = "tvg-oeste-"
  # Passe aqui a configuração de provider para a região oeste.
}
