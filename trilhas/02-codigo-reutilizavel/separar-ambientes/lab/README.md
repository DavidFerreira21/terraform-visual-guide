# Lab 02.15 · Separar ambientes

[← Aula 02.15](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como compartilhar código sem compartilhar state? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`modules/bucket-naming/main.tf`](modules/bucket-naming/main.tf), [`envs/dev/main.tf`](envs/dev/main.tf), [`envs/prod/main.tf`](envs/prod/main.tf).

## Observe e experimente

1. Do diretório lab, execute `terraform -chdir=envs/dev init` e `terraform -chdir=envs/prod init`.
2. Execute `terraform -chdir=envs/dev plan -out=dev.tfplan` e aplique somente esse plano local com `terraform -chdir=envs/dev apply dev.tfplan`.
3. Compare `terraform -chdir=envs/dev state list` com `terraform -chdir=envs/prod plan`. Inspecione o diretório de prod: ele ainda não tem state gravado.
4. Limpe dev com `terraform -chdir=envs/dev plan -destroy -out=limpeza.tfplan`, revise a exclusão local e depois `terraform -chdir=envs/dev apply limpeza.tfplan`. Não execute apply em prod.

## Resultado esperado

A raiz dev tem seu próprio state e nome curso-dev-logs. A raiz prod ainda mostra uma criação local no plan, com curso-prod-logs.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Mude o contrato do módulo comum para exigir uma tag. Observe o erro nas duas raízes e explique como versionaria a mudança num repositório real.

## Diagnóstico

1. Diretórios distintos isolam permissões AWS por si só?
2. Por que os endereços podem ser iguais sem conflito?
3. O que identifica o state remoto de cada ambiente?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. A sequência anterior já inclui a limpeza revisada do recurso terraform_data. Confira que não restaram objetos com state list onde o lab aplicou e remova os arquivos de plano gerados. Preserve os arquivos de configuração.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
