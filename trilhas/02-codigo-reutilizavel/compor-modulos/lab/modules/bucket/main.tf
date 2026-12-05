terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}
variable "prefixo" {
  type = string
}
variable "tags" {
  type    = map(string)
  default = {}
}
resource "aws_s3_bucket" "lab" {
  bucket_prefix = var.prefixo
  tags          = var.tags
}
resource "aws_s3_bucket_public_access_block" "lab" {
  bucket                  = aws_s3_bucket.lab.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
output "bucket_id" {
  value = aws_s3_bucket.lab.id
}
