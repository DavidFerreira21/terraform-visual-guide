# Lab 03.06 · Importar sem recriar

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../refresh-only/lab/README.md) · [Próxima →](../../moved/lab/README.md)

## Objetivo e hipótese

Crie manualmente um bucket vazio próprio do lab e ligue-o ao endereço `aws_s3_bucket.lab`. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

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

1. Na conta de sandbox confirmada, crie um bucket vazio com o mesmo nome fornecido em `TF_VAR_bucket_name`. Mantenha as proteções padrão, não grave arquivos e não adicione tags.
2. Rode `terraform init` e `terraform plan -out=import.tfplan`. Confira o ID e o resumo antes de apontar qualquer apply.
3. Se houver mudança além da importação, pare e compare configuração real e HCL. Continue só com a importação sem ações inesperadas.
4. Rode `terraform apply import.tfplan`, depois `terraform state list` e `terraform plan`. Confira que o endereço consta e não é proposto outro bucket.

## Resultado esperado

O plano mostra uma importação e nenhuma criação. Depois de aplicar a importação, o mesmo bucket existe e é gerenciado naquele endereço.

## Diagnóstico e reflexão

- O ID segue a documentação do aws_s3_bucket?
- A configuração tem tags ou atributos divergentes?
- Esse ID já aparece num state diferente?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Somente para o bucket que você acabou de criar para o exercício: retire o bloco `import` ou mantenha-o como histórico e revise `terraform plan -destroy -out=destroy.tfplan`. Aplique se for o único objeto esperado e estiver vazio. Não faça este procedimento com recurso preexistente fora do sandbox.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/import)
