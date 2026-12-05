# 🧪 Lab 01.02 · Anatomia de um projeto Terraform

[← Lab 01.01](../../infraestrutura-como-codigo/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.03 →](../../ler-hcl/lab/README.md)

## Objetivo e hipótese

Mude apenas a organização física dos arquivos. O plan deve continuar sem mudanças, porque os endereços e argumentos permanecem iguais.

**Ambiente:** Terraform, sem conta AWS ou custo. Trabalhe em cópia desta pasta; usa somente `terraform_data`.

## Experimento

1. Rode `terraform init`, `terraform plan` e, após revisar a única criação de teste, `terraform apply`.
2. Antes de editar, identifique em [main.tf](main.tf) o bloco de requisitos, a variável, o recurso e o output.
3. Mova o bloco `terraform` para `versions.tf`, a variável para `variables.tf` e o output para `outputs.tf`. Remova os blocos movidos do arquivo original. Não altere nomes nem valores.
4. Rode `terraform fmt`, `terraform validate` e `terraform plan`. Como contraprova, renomeie **só o arquivo** `outputs.tf` para `saidas.tf` e repita o plan.

## Evidência e diagnóstico

- [ ] O plan não solicita mudança de recursos após separar ou renomear arquivos.
- [ ] O comando `terraform output nome` devolve o mesmo valor.
- Se o validate indicar declaração duplicada, qual bloco provavelmente ficou em dois arquivos?
- Se o output desaparecer, o arquivo ainda termina em `.tf` e ainda está na raiz?
- Se o plan propor recriar o recurso, você mudou o rótulo do bloco ou somente o caminho do arquivo?

## Limpeza

Rode `terraform plan -destroy`; confirme que é só `terraform_data.projeto` antes de rodar `terraform destroy` nesta cópia.

## 🔗 Referência

- [Terraform: arquivos e estrutura](https://developer.hashicorp.com/terraform/language/files)
