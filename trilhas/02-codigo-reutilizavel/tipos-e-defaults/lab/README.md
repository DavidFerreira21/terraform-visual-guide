# Lab 02.02 · Tipos e valores padrão

[← Aula 02.02](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Que forma a entrada deve ter? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Após `terraform init`, rode `terraform plan` e anote os campos preenchidos.
2. Rode `terraform plan -var='config={prefixo="curso", regioes=["us-east-1","us-east-1"]}'`.
3. Troque a lista por `regioes = { primario = "us-east-1" }` usando o mesmo argumento. Leia o erro: a entrada tem a forma errada.

## Resultado esperado

No primeiro plan, o default da variável fornece o prefixo, e os defaults dos atributos fornecem regiões e tags. No segundo plan, há uma única região porque o tipo é set. No terceiro, o Terraform rejeita o valor.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Remova o default da variável e use `terraform plan -input=false` sem argumentá-la. Compare esse erro com o erro de tipo.

## Diagnóstico

1. Que default preenche tags quando você passa apenas prefixo?
2. Quando um set é melhor que uma lista?
3. Qual a diferença entre um mapa e um objeto?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/type-constraints)
