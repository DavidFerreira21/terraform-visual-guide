terraform {
  required_version = ">= 1.10.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100.0"
    }
  }
}

variable "sandbox_account_id" {
  type = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.sandbox_account_id))
    error_message = "Informe os 12 dígitos da conta AWS de sandbox."
  }
}

provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = [var.sandbox_account_id]
}

resource "aws_s3_bucket" "aula" {
  bucket_prefix = "tvg-01-"
  tags = {
    Project = "terraform-visual-guide"
  }
}

resource "aws_s3_bucket_public_access_block" "aula" {
  bucket = aws_s3_bucket.aula.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "aula" {
  bucket = aws_s3_bucket.aula.id

  versioning_configuration {
    status = "Enabled"
  }
}

output "bucket_nome" {
  value = aws_s3_bucket.aula.id
}
