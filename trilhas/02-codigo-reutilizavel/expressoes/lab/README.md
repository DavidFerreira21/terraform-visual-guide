# Lab 02.05 · Transformar dados com expressões

[← Aula 02.05](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como derivar outra forma dos dados? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Rode `terraform init` e `terraform plan`.
2. Compare todos os nomes com as chaves do mapa classificado.
3. Ative demo, então adicione um ambiente chamado qa. Antes de rodar outro plan, preveja os outputs.
4. Abra `terraform console` e avalie `[for a in local.ambientes : a.nome if a.ativo]`; saia com `exit`.

## Resultado esperado

O splat inclui demo mesmo desativado; o for com filtro só inclui ativos; apenas prod recebe critico.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Reescreva a projeção de todos os nomes com `for`, mantendo o mesmo valor. Qual código você prefere para incluir um filtro?

## Diagnóstico

1. Quando um for é mais expressivo que um splat?
2. Que expressão filtra e qual apenas projeta?
3. Por que prod recebe outro valor?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/for)
