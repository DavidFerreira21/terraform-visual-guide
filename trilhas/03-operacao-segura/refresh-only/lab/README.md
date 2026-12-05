# Lab 03.05 · Refresh-only

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../detectar-drift/lab/README.md) · [Próxima →](../../importar/lab/README.md)

## Objetivo e hipótese

Compare os modos de plan para a mesma mudança de tag. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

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

1. Inicialize, revise `terraform plan -out=baseline.tfplan` e aplique o plano para o bucket vazio desta prática.
2. Pelo console de sandbox, mude somente a tag `Mode` do bucket para `manual`.
3. Rode `terraform plan` e depois `terraform plan -refresh-only -out=refresh.tfplan`. Compare os detalhes com `terraform show refresh.tfplan`.
4. Só se o plano salvo for de refresh e refletir a tag esperada, rode `terraform apply refresh.tfplan`. Confira a tag no console AWS e execute outro `terraform plan` sem editar o HCL.

## Resultado esperado

O refresh grava `manual` no snapshot sem reverter a tag. O plan normal ainda propõe voltar para `original`.

## Diagnóstico e reflexão

- O arquivo aplicado corresponde ao plan -refresh-only ou ao baseline?
- Você editou HCL sem querer antes da segunda comparação?
- A leitura está autenticada na conta em que a tag foi modificada?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise e aplique um plano de destruição que contenha apenas o bucket vazio criado por você.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/cli/commands/plan)
