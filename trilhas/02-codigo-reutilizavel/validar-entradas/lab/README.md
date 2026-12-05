# Lab 02.03 · Validação de entradas

[← Aula 02.03](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Qual valor pode atravessar o contrato? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Inicialize com `terraform init`.
2. Planeje com `terraform plan -var="ambiente=dev"`; confirme que a entrada passa.
3. Planeje com `terraform plan -var="ambiente=prdo"`. Leia a regra e a mensagem.
4. Adicione `qa` ao conjunto permitido e ajuste a mensagem; teste de novo com o valor certo e com uma grafia errada.

## Resultado esperado

`prdo` é string, mas o plan falha até o usuário corrigir o valor. Não há criação de recurso.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Mude a regra para aceitar duas grafias somente após normalizá-las. Discuta se normalizar silenciosamente ajuda ou mascara erro.

## Diagnóstico

1. Que informação torna uma mensagem de erro útil?
2. Por que o tipo sozinho não pega prdo?
3. Onde ficaria a regra que consulta um recurso já existente na AWS?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/values/variables)
