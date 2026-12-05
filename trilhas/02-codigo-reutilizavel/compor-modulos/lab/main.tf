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
module "bucket" {
  source  = "./modules/bucket"
  prefixo = "tvg-0212-"
}
# Adicione aqui a chamada ao módulo versionamento.
