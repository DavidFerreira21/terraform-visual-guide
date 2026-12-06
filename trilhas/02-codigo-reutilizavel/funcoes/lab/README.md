# Lab 02.06 · Funções: achar, escolher e testar

[← Aula 02.06](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como descobrir a função certa sem decorar? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Abra o [catálogo oficial de funções](https://developer.hashicorp.com/terraform/language/functions) e encontre as páginas de `format` e `merge`. Identifique os argumentos e o tipo de retorno.
2. Rode `terraform init` e entre em `terraform console`. Avalie `merge({Equipe = "plataforma", Ambiente = "padrao"}, {Ambiente = "dev"})` e `format("%s-%s-logs", "curso", "dev")`; saia com `exit`. Digite só a expressão em cada linha: o sinal `>` é o prompt exibido pelo console.
3. Rode `terraform plan -var="projeto=observabilidade"` e confira o nome e as tags. Não precisa aplicar.
4. Descubra uma função não listada na aula para converter `"Meu Projeto"` em minúsculas. Teste no console e explique a limitação: minúsculas não removem espaços.

## Resultado esperado

No plan, procure `nome = "observabilidade-dev-logs"` e `Ambiente = "dev"` na saída planejada. No console, a segunda entrada de merge é a que vence numa chave repetida.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Use o catálogo para descobrir também como substituir espaços por hífens. Teste dois casos e explique pelo menos mais uma regra que um nome de bucket real precisaria respeitar.

## Diagnóstico

1. Qual saída prova o comportamento numa colisão de chaves?
2. Por que consultar a assinatura antes de usar uma função?
3. Que diferença existe entre lookup e try?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/functions)
