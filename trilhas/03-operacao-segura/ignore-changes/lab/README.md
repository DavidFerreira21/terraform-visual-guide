# Lab 03.10 · Ignore changes

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../prevent-destroy/lab/README.md) · [Próxima →](../../removed/lab/README.md)

## Objetivo e hipótese

Permita que o console simule o sistema autorizado a gerir somente a tag Mode. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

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

1. Inicialize, revise e aplique o plan do bucket de sandbox. No console da AWS, mude apenas `Mode` para `manual`.
2. Rode `terraform plan` e confira que o Terraform quer voltar para `original`. Não aplique.
3. Dentro do bloco do bucket, adicione:

```hcl
lifecycle {
  ignore_changes = [tags["Mode"]]
}
```

4. Rode `terraform plan` novamente. Depois altere `Guide` no HCL e repita: a proposta sobre esta segunda tag deve voltar a aparecer.

## Resultado esperado

Mode deixa de exigir atualização com a regra; Guide continua produzindo diff quando alterada.

## Diagnóstico e reflexão

- O caminho do campo ignora uma tag ou o mapa inteiro?
- A alteração no console ocorreu após a primeira criação?
- Que efeito aparece no plan quando Guide muda?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise a destruição apenas do bucket vazio provadamente criado neste exercício. Não faça apply dos plans de comparação.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
