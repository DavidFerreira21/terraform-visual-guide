# Lab 02.04 · Locals e outputs

[← Aula 02.04](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

O valor fica dentro ou sai do módulo? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Execute `terraform init` e `terraform plan`.
2. Rode `terraform plan -var="ambiente=qa"` e compare o output.
3. Acrescente a região em outro local. Não exponha esse valor: ele não deve aparecer na seção de outputs.
4. Exponha o valor com um output próprio e compare os planos.

## Resultado esperado

O nome calculado muda com a entrada; somente outputs declarados aparecem na seção de outputs.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Renomeie o local, mantendo o mesmo output. Em seguida renomeie o output. Discuta qual mudança afeta um consumidor.

## Diagnóstico

1. Como um pai lê o output de um filho?
2. Qual das duas declarações é parte do contrato?
3. De onde vêm os valores usados em locals?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/values/outputs)
