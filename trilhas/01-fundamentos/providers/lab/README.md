# 🧪 Lab 01.04 · Providers e autenticação AWS

[← Lab 01.03](../../ler-hcl/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.05 →](../../resources-data-sources/lab/README.md)

## Objetivo e hipótese

Confirme que o Terraform está usando a identidade de sandbox esperada sem aplicar infraestrutura. Um perfil pronto na AWS é suficiente; não crie outro usuário IAM.

**Ambiente:** Terraform, AWS CLI, rede para obter o provider e credencial temporária de sandbox. Nenhum recurso é criado. Trabalhe em uma cópia de [main.tf](main.tf).

## Experimento

1. Defina `AWS_PROFILE` com seu perfil e `TF_VAR_sandbox_account_id` com os 12 dígitos da **conta de sandbox que você confirmou no console**. Confira com `aws sts get-caller-identity --profile "$AWS_PROFILE"`. Não derive a conta esperada da própria resposta.
2. Rode `terraform init` e `terraform providers`. Identifique `hashicorp/aws` e verifique a seleção no `.terraform.lock.hcl`.
3. Rode `terraform plan`; compare o output `conta` com a conta esperada. Não rode apply: a leitura no plan basta.
4. Como contraprova, rode `terraform plan -var='sandbox_account_id=000000000000'`. O provider deve recusar a conta que efetivamente autenticou. Não tente outro perfil para contornar a recusa.

## Evidência e diagnóstico

- [ ] A identidade coincide com a conta esperada e a contraprova falha por conta incompatível.
- Se aparecer erro de sessão expirada, renove a sessão do próprio perfil e confirme o STS.
- Se o Terraform instalar outro provider, compare `source` e o lockfile.
- Se CLI e Terraform discordarem, veja se variáveis de credenciais no shell estão sobrepondo o perfil.

## Limpeza

Nenhum recurso foi criado; não há destroy. Não compartilhe o output de identidade fora do ambiente do lab.

## 🔗 Referência

- [Provider AWS: referência oficial](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
