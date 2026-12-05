# Lab 02.01 · Fontes e precedência de variáveis

[← Aula 02.01](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

De onde vem o valor efetivo? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Rode `terraform init` e use `terraform plan` para observar o default.
2. Em um shell POSIX, execute `TF_VAR_ambiente=qa terraform plan`.
3. Crie `terraform.tfvars` com `ambiente = "staging"`. Repita o comando anterior.
4. Execute `TF_VAR_ambiente=qa terraform plan -var="ambiente=prod"`. Os nomes são rótulos fictícios: não há credenciais nem destinos AWS.

## Resultado esperado

Na seção de outputs veja, na ordem, `dev`, `qa`, `staging` e `prod`.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Crie outro arquivo, `extra.tfvars`, e inverta a ordem de `-var-file=extra.tfvars` e `-var=ambiente=prod`. Justifique a diferença.

## Diagnóstico

1. Por que não devemos cadastrar um segredo em terraform.tfvars?
2. Qual fonte vence ambiente e arquivo automático?
3. Trocar a ordem dos argumentos explícitos pode mudar o resultado?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/values/variables)
