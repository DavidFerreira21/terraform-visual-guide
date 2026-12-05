# Lab 02.17 · Testar o contrato do módulo

[← Aula 02.17](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como provar comportamento sem publicar infraestrutura? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf), [`tests/contrato.tftest.hcl`](tests/contrato.tftest.hcl).

## Observe e experimente

1. Use Terraform 1.7 ou superior neste lab. Rode `terraform init` e `terraform test`.
2. Confira os dois casos e a mensagem final do teste.
3. Troque `-logs` por `-arquivo` só na expressão de output do módulo. Antes de testar, preveja qual caso falha.
4. Rode `terraform test`, leia a asserção e reverta a mudança; teste novamente.

## Resultado esperado

Dois casos passam inicialmente; ao alterar o contrato, o caso nome_valido falha enquanto entrada_invalida continua passando. Nenhum recurso AWS é criado.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Adicione outro teste para um limite de tamanho de prefixo. Mostre o erro esperado e por que a falha pertence à variável.

## Diagnóstico

1. O que um mock de provider não pode provar?
2. Que parte do contrato é observável em um plan?
3. Por que testar a entrada inválida mesmo com uma validação declarada?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/tests)
