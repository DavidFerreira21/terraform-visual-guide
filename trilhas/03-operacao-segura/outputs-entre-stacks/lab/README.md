# Lab 03.15 · Outputs entre stacks

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../target/lab/README.md)

## Objetivo e hipótese

Escreva um parâmetro de valor público fictício e prove que a raiz consumidora só depende dele. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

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

1. Defina um caminho único no sandbox: `export TF_VAR_parameter_name="/terraform-visual-guide/$TFVG_RUN_ID/service-name"`. Confirme a conta e a região.
2. Rode `terraform -chdir=producer init` e `terraform -chdir=producer plan -out=producer.tfplan`. Abra com `terraform -chdir=producer show producer.tfplan`. Prossiga só se for **um parâmetro Standard novo** com o nome esperado: `terraform -chdir=producer apply producer.tfplan`.
3. Rode `terraform -chdir=consumer init` e `terraform -chdir=consumer plan`. Confira o valor no output previsto; o consumidor não precisa aplicar.
4. Compare os HCLs: consumidor não usa arquivo, bucket ou endereço de state do produtor. Como desafio opcional, use um perfil de leitura já provisionado para o parâmetro, sem acesso ao state do produtor.

## Resultado esperado

Saída prevista com a string fictícia e nenhum recurso AWS a criar na raiz consumidora. O caminho do state do produtor não consta na configuração consumidora.

## Diagnóstico e reflexão

- O produtor aplicou antes de o consumidor consultar?
- Os dois perfis usam a mesma região e o mesmo nome de parâmetro?
- Qual é a menor permissão de leitura necessária sem abrir o state do produtor?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise `terraform -chdir=producer plan -destroy -out=destroy.tfplan` e aplique apenas se remover o parâmetro Standard exato do exercício. O consumidor em modo plan não precisa de destruição.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/state/remote-state-data)
