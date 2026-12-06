# 🧪 Lab 01.02 · Anatomia de um projeto Terraform

[← Lab 01.01](../../infraestrutura-como-codigo/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.03 →](../../ler-hcl/lab/README.md)

## Objetivo e hipótese

Mude apenas a organização física dos arquivos. O plan deve continuar sem mudanças, porque os endereços e argumentos permanecem iguais.

**Ambiente:** Terraform, sem conta AWS ou custo. Trabalhe em cópia desta pasta; usa somente `terraform_data`.

## 1 · Crie o ponto de partida

Abra no terminal a cópia da pasta `trilhas/01-fundamentos/anatomia-projeto/lab`, onde está o [main.tf](main.tf). Este lab começa do zero; não copie o state do exercício anterior.

```bash
terraform init
terraform plan
```

Confirme que o plano só cria `terraform_data.projeto`. Rode `terraform apply` e confirme apenas se a proposta continuar igual. Rode `terraform output nome`: espere `"aula-anatomia"`.

## 2 · Separe os blocos sem mudar os valores

Mova os blocos inteiros (da primeira linha até a chave de fechamento) para estes arquivos, todos **na mesma pasta**:

| Bloco no `main.tf` | Novo arquivo |
| --- | --- |
| `terraform` | `versions.tf` |
| `variable "nome"` | `variables.tf` |
| `output "nome"` | `outputs.tf` |

Não duplique os blocos. Deixe `resource "terraform_data" "projeto"` no `main.tf`, sem editar rótulos ou valores.

```bash
terraform fmt
terraform validate
terraform plan
terraform output nome
```

Espere `No changes` e o mesmo valor do output. Renomeie **só o arquivo** `outputs.tf` para `saidas.tf` e rode outro `terraform plan`. Nada deve mudar: nessa pasta o Terraform lê os arquivos `.tf` juntos, não pelo nome.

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
