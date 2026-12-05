# Lab 02.11 · Criar um módulo

[← Aula 02.11](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como transformar uma configuração numa unidade reutilizável? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Use somente uma conta AWS de sandbox e um perfil já configurado pela sua organização. O lab faz **somente plan**, com chamadas de leitura ao provider; não execute apply. Não reutilize credenciais ou recursos de produção.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Confirme a sandbox, rode `terraform init` e avalie `terraform plan`. Não aplique.
2. Crie `modules/bucket/`. Mova o resource para `main.tf` desse diretório. Crie `variables.tf` para prefixo e tags e `outputs.tf` para o ID. Declare `required_providers` no filho, mas deixe `provider "aws"` na raiz.
3. Na raiz, substitua o resource por uma chamada `module "bucket"` com `source = "./modules/bucket"`, o mesmo prefixo e as mesmas tags. O output da raiz deve ler `module.bucket.bucket_id`.
4. Rode `terraform init`, `terraform fmt -recursive`, `terraform validate` e `terraform plan`. Confirme as propriedades e o novo endereço.

## Resultado esperado

Antes havia um aws_s3_bucket.lab e, depois, um module.bucket.aws_s3_bucket.lab. Ambos têm as mesmas tags e prefixo no plan.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Transforme um campo em regra interna e outro em entrada opcional com default. Mostre que a raiz ficou menor sem esconder o comportamento.

## Diagnóstico

1. Se o primeiro plan tivesse sido aplicado, qual diferença exigiria cuidado?
2. Quais valores pertencem à raiz?
3. Por que o requisito de provider também é declarado no filho?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

O lab não aplica nenhum plano; não há bucket para excluir e não há custo de recurso provisionado. Se salvou um plano, apague apenas o arquivo de plano local. Não rode destroy em uma conta para “limpar” um exercício que não aplicou nada.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/structure)
