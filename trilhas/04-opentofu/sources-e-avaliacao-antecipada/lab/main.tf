variable "variante" {
  type    = string
  default = "padrao"
}

locals {
  caminho = "./modules/s3-${var.variante}"
}

module "bucket" {
  source = local.caminho
}

output "perfil" {
  value = module.bucket.perfil
}
