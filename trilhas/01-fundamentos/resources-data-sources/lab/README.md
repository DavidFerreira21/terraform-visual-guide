# 🧪 Lab 01.06 · Resources vs. data sources

[← Lab 01.05](../../aws-emulator/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.07 →](../../referencias-grafo/lab/README.md)

## Objetivo e hipótese

Leia a identidade atual e monte o plano de um bucket cuja tag depende da conta lida. **Não execute apply.**

**Ambiente:** Terraform, AWS CLI, acesso de leitura à sua sandbox e rede. Defina `AWS_PROFILE` e `TF_VAR_sandbox_account_id` com valores já verificados. Confirme a conta com `aws sts get-caller-identity`. O plan não cria recursos nem gera custo de armazenamento.

**Modo sem conta AWS:** abra uma cópia limpa deste lab na sessão do [AWS Emulator](../../aws-emulator/lab/README.md). O script já configura o endpoint e a conta esperada; não defina perfil real. Aqui também é só `plan`: não rode `apply`.

## Experimento

1. Leia [main.tf](main.tf) e identifique cada declaração. Rode `terraform init` e `terraform plan`.
2. Localize a leitura da identidade. Confirme que o único endereço da lista de criações é `aws_s3_bucket.aula`.
3. Acrescente no mapa `tags` a tag `Account` com o ID vindo da data source, sem duplicar o mapa. Rode novo plan e confira a tag.
4. Remova temporariamente apenas a declaração `resource`, mantendo a leitura e o output. Rode novo plan. Reponha o bloco no arquivo, sem aplicar.

## Evidência e diagnóstico

- [ ] A identidade é consultada, mas nunca aparece na lista de criação do plan.
- [ ] O plan muda de uma criação para nenhuma quando o recurso gerenciado é retirado.
- Qual parte do plan comprova que a tag veio da consulta e não de um literal?
- Se a leitura falhar por credencial, você chegou a gerenciar algum objeto? Por quê?
- Se data aparecesse apenas no apply em outro exemplo, que dependência você procuraria?

## Limpeza

Não rode destroy: o laboratório não criou infraestrutura.

## 🔗 Referência

- [Terraform: data sources](https://developer.hashicorp.com/terraform/language/data-sources)
