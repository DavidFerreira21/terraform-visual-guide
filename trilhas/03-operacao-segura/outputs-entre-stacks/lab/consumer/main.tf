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

variable "parameter_name" {
  type = string
}

data "aws_ssm_parameter" "service" {
  name            = var.parameter_name
  with_decryption = false
}

output "service_name" {
  value = data.aws_ssm_parameter.service.insecure_value
}
