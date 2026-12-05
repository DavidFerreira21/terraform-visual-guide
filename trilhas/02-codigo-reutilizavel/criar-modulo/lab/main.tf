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
resource "aws_s3_bucket" "lab" {
  bucket_prefix = "tvg-0211-"
  tags          = { Equipe = "plataforma" }
}
output "bucket_id" {
  value = aws_s3_bucket.lab.id
}
