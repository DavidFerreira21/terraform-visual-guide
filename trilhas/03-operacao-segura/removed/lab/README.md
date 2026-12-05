# Lab 03.11 · Bloco removed

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../ignore-changes/lab/README.md) · [Próxima →](../../falha-apply/lab/README.md)

## Objetivo e hipótese

Retire o vínculo ao bucket e confirme no console que ele ainda existe. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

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

1. Inicialize, revise e aplique somente o plan do bucket vazio do exercício. Anote o nome e confirme a existência no console.
2. Remova o bloco `resource "aws_s3_bucket" "lab"` e coloque em seu lugar:

```hcl
removed {
  from = aws_s3_bucket.lab

  lifecycle {
    destroy = false
  }
}
```

3. Rode `terraform plan -out=forget.tfplan`. Aplique apenas se o plan disser que o Terraform deixará de gerenciar o bucket **sem destruir**.
4. Consulte `terraform state list` e o console. Registre o endereço ausente e o bucket ainda existente.

## Resultado esperado

O endereço deixa de aparecer em state list e o bucket continua acessível no console S3.

## Diagnóstico e reflexão

- Há destroy=false no lifecycle do removed?
- O from corresponde ao endereço que estava no state?
- O console está olhando a mesma conta em que o bucket foi criado?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Exclua **manualmente no console de sandbox** apenas o bucket vazio que você criou neste lab. O Terraform não o destruirá a partir deste state, pois perdeu o vínculo. Não delete objetos de outro dono.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/block/removed)
