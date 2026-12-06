# 🧪 Lab 04.05 · Providers por região com for_each

[↑ Aula](../README.md) · [Camada 04](../../README.md)

## O que você vai observar

O mesmo HCL é aceito no OpenTofu, mas o bloco de provider não é aceito num módulo Terraform comum. O lab substitui o provider AWS do desenho pelo provider embutido, chamado `terraform`, e usa regiões apenas como nomes de teste. **Não usa Registry, rede, credenciais nem AWS.**

## Passos

1. Abra [opentofu/main.tf](opentofu/main.tf). O provider é configurado para as chaves de `regioes_configuradas`, enquanto os recursos são definidos pelas chaves de `regioes_ativas`. A referência `terraform.por_regiao[each.key]` conecta cada recurso à configuração correspondente.
2. No terminal, dentro de `lab/`, execute:

   ```bash
   tofu -chdir=opentofu init
   tofu -chdir=opentofu plan
   ```

   Espere duas criações locais, `terraform_data.exemplo["sa-east-1"]` e `terraform_data.exemplo["us-east-1"]`. Este plan confirma os endereços da configuração de teste, não provisionamento multirregional na AWS.
3. Compare na outra pasta ([mesmo código](terraform/main.tf), cache separado):

   ```bash
   terraform -chdir=terraform init
   ```

   Na versão testada, a configuração falha com `Reserved argument name in provider block` para `for_each` e também rejeita a referência com chave de instância. São erros esperados ao interpretar o HCL.

## Desafio

Se você introduzir uma terceira chave, o que mudaria no código com aliases fixos? Depois, descreva a ordem para retirar uma região que já tem recursos: primeiro os recursos, depois a configuração de provider.

## Limpeza

Nada foi provisionado. Apague só as pastas temporárias do exercício.
