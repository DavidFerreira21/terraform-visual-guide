# Lab 02.09 · Consumir um módulo

[← Aula 02.09](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como reutilizar um módulo sem abrir a implementação? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`modules/bucket-naming/main.tf`](modules/bucket-naming/main.tf), [`main.tf`](main.tf).

## Observe e experimente

1. Leia apenas a raiz e identifique source, inputs e outputs. Antes de ler o filho, anote os dois nomes esperados.
2. Rode `terraform init` e `terraform plan`. Localize os dois endereços completos no plan.
3. Passe `tags = { Equipe = "plataforma" }` só para module.qa. Confira em qual endereço a tag aparece no próximo plan.

## Resultado esperado

Os nomes são curso-dev-logs e curso-qa-logs. Os recursos são simulações locais, e seus endereços têm prefixos module.dev e module.qa distintos.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Adicione uma terceira chamada com outro prefixo. Explique por que alterar source e alterar uma variável têm etapas operacionais diferentes.

## Diagnóstico

1. Como o filho expõe um resultado para a raiz?
2. Onde começa o módulo raiz?
3. Por que duas chamadas geram dois endereços?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/syntax)
