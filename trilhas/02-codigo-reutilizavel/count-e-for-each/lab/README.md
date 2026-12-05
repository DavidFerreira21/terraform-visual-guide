# Lab 02.07 · count ou for_each?

[← Aula 02.07](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

O endereço usa posição ou identidade? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Execute `terraform init` e `terraform plan -out=inicial.tfplan`. Confira seis entradas terraform_data, sem AWS.
2. Aplique exatamente esse plano: `terraform apply inicial.tfplan`.
3. Execute `terraform plan -var='nomes=["api","web"]'`, sem aplicar a alteração; compare índices e chaves.
4. Para limpar, use `terraform plan -destroy -out=limpeza.tfplan`, confira as seis exclusões locais e aplique `terraform apply limpeza.tfplan`. Remova os arquivos de plano locais.

## Resultado esperado

`por_indice[1]` muda de jobs para web e `[2]` é removido. `por_chave["jobs"]` sai sem deslocar web. O efeito exato de uma mudança de valores depende do recurso.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Reordene para web, jobs, api sem remover nada (recrie o estado inicial local antes, se limpou). Explique o plan dos dois recursos.

## Diagnóstico

1. Por que alterar a chave pode exigir moved?
2. Que identificação fica no state em cada modelo?
3. Quando count é suficiente?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. A sequência anterior já inclui a limpeza revisada do recurso terraform_data. Confira que não restaram objetos com state list onde o lab aplicou e remova os arquivos de plano gerados. Preserve os arquivos de configuração.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/meta-arguments/for_each)
