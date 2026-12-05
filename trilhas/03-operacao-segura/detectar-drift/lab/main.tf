terraform {
  required_version = ">= 1.11.0, < 2.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

variable "sandbox_account_id" {
  type = string
}

provider "aws" {
  allowed_account_ids = [var.sandbox_account_id]
}

variable "bucket_name" {
  type = string
}

resource "aws_s3_bucket" "lab" {
  bucket = var.bucket_name
  tags   = { Guide = "Terraform Visual Guide", Mode = "original" }
}
