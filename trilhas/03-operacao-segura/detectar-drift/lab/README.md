# Lab 03.04 · Drift

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../proteger-state/lab/README.md) · [Próxima →](../../refresh-only/lab/README.md)

## Objetivo e hipótese

Provoque drift só na tag Mode de um bucket vazio de sandbox. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+, AWS CLI e um **sandbox AWS dedicado**, sem dados reais. Não use conta ou perfil de produção. Use um perfil autorizado, de preferência SSO, região explícita e identidade com escopo mínimo. Não versione credenciais, planos salvos ou states.

```bash
export AWS_PROFILE=seu-perfil-de-sandbox
export AWS_REGION=us-east-1
export TF_VAR_sandbox_account_id=123456789012 # troque pelo ID da conta de sandbox que você já confirmou
export TFVG_RUN_ID="$(date +%s)-$RANDOM"
aws sts get-caller-identity --query Account --output text
```

Pare se o resultado não for o ID de sandbox que você definiu. Nos labs com bucket de recurso, defina também `export TF_VAR_bucket_name="tfvg-$TF_VAR_sandbox_account_id-$TFVG_RUN_ID"`. Mantenha o bucket vazio; operações do S3 podem gerar pequenas cobranças. O lab de SSM usa apenas um parâmetro Standard e chamadas de API; confirme a política e a tabela de custos da conta.

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Faça `terraform init`, `terraform plan -out=baseline.tfplan` e `terraform show baseline.tfplan`. Confirme o bucket e a conta de sandbox, então execute `terraform apply baseline.tfplan`.
2. Na AWS, encontre **somente** o bucket do exercício e altere no console a tag `Mode` de `original` para `manual`. Não mude acesso público, rede ou permissões.
3. Rode `terraform plan`. Anote o valor encontrado na AWS e o valor proposto pelo Terraform.
4. Experimente adotar a mudança: edite apenas `Mode` no HCL para `manual` e rode outro plan. Compare os resultados antes de decidir se volta o código ao original.

## Resultado esperado

O plan original propõe voltar a tag para `original`; ao alinhar HCL com `manual`, essa ação deixa de ser necessária.

## Diagnóstico e reflexão

- A tag mudou no mesmo bucket que aparece no state?
- O plan foi feito sem -refresh=false?
- Qual mudança no código faria o plan adotar a intervenção?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise `terraform plan -destroy -out=destroy.tfplan` e aplique só se a única remoção for o bucket vazio desse lab. Se você não criou o bucket, não destrua nada.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/tutorials/state/resource-drift)
