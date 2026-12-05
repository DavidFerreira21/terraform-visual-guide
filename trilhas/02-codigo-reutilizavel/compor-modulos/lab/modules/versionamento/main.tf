terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}
variable "bucket_id" {
  type = string
}
resource "aws_s3_bucket_versioning" "lab" {
  bucket = var.bucket_id
  versioning_configuration {
    status = "Enabled"
  }
}
