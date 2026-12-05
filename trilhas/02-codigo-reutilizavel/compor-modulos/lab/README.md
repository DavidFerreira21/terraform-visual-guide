# Lab 02.12 · Compor módulos

[← Aula 02.12](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Como conectar módulos sem consultas duplicadas? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Use somente uma conta AWS de sandbox e um perfil já configurado pela sua organização. O lab faz **somente plan**, com chamadas de leitura ao provider; não execute apply. Não reutilize credenciais ou recursos de produção.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`modules/bucket/main.tf`](modules/bucket/main.tf), [`modules/versionamento/main.tf`](modules/versionamento/main.tf), [`main.tf`](main.tf).

## Observe e experimente

1. Leia o contrato dos dois filhos. Consulte a sandbox com `aws sts get-caller-identity`.
2. Rode `terraform init` e `terraform plan`. Na raiz, escreva `module "versionamento"` com `source = "./modules/versionamento"`.
3. Em vez de codificar um ID, use `bucket_id = module.bucket.bucket_id`. Rode `terraform init` de novo e depois `terraform plan`.
4. Rode `terraform graph` para localizar a dependência e confira se o status de versionamento é Enabled. Não aplique.

## Resultado esperado

O plan passa a incluir o versionamento. O bucket do versionamento ainda não tem ID no plan, mas o grafo já sabe a ordem necessária.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Passe um ID fixo fictício e compare o grafo, sem aplicar. Por que isso quebra a relação lógica entre os módulos?

## Diagnóstico

1. O que acontece se o filho A renomear seu output?
2. Onde deve ficar a composição?
3. Por que a referência é suficiente sem depends_on?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

O lab não aplica nenhum plano; não há bucket para excluir e não há custo de recurso provisionado. Se salvou um plano, apague apenas o arquivo de plano local. Não rode destroy em uma conta para “limpar” um exercício que não aplicou nada.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
