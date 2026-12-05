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
module "logs" {
  source  = "./modules/bucket-seguro"
  prefixo = "tvg-0210-"
}
output "bucket_id" {
  value = module.logs.bucket_id
}
