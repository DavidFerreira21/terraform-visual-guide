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
variable "regras" {
  type    = map(number)
  default = { temporarios = 7, relatorios = 30 }
}
resource "aws_s3_bucket" "lab" {
  bucket_prefix = "tvg-0208-"
}
resource "aws_s3_bucket_lifecycle_configuration" "lab" {
  bucket = aws_s3_bucket.lab.id
  dynamic "rule" {
    for_each = var.regras
    content {
      id     = rule.key
      status = "Enabled"
      filter {
        prefix = "${rule.key}/"
      }
      expiration {
        days = rule.value
      }
    }
  }
}
