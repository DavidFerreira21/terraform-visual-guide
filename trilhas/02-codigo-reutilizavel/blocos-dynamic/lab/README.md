# Lab 02.08 · Blocos dynamic

[← Aula 02.08](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como gerar vários blocos dentro de um recurso? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Use somente uma conta AWS de sandbox e um perfil já configurado pela sua organização. O lab faz **somente plan**, com chamadas de leitura ao provider; não execute apply. Não reutilize credenciais ou recursos de produção.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Confirme o perfil isolado com `aws sts get-caller-identity`, então rode `terraform init`.
2. Rode `terraform plan`. Observe um endereço do bucket e **um** endereço da configuração lifecycle, com dois blocos rule.
3. Passe `terraform plan -var='regras={temporarios=14}'`. O número de blocos cai, enquanto a configuração continua sendo um único recurso.
4. Pare no plan. As regras de expiração são conceituais neste lab; nunca use um bucket com dados reais aqui.

## Resultado esperado

O primeiro plan mostra dois blocos `rule` no mesmo recurso. O segundo mostra um. Nenhum objeto AWS é criado ou alterado.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Faça a mesma versão de uma regra com bloco rule estático. Compare legibilidade e quando a configuração dinâmica compensa.

## Diagnóstico

1. Em que ponto o schema do provider limita o dynamic?
2. Por que o endereço do recurso não é multiplicado?
3. De onde vêm rule.key e rule.value?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

O lab não aplica nenhum plano; não há bucket para excluir e não há custo de recurso provisionado. Se salvou um plano, apague apenas o arquivo de plano local. Não rode destroy em uma conta para “limpar” um exercício que não aplicou nada.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/dynamic-blocks)
