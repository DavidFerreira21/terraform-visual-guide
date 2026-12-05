# Lab 02.10 · O que merece virar módulo?

[← Aula 02.10](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Onde a responsabilidade do módulo começa e termina? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Use somente uma conta AWS de sandbox e um perfil já configurado pela sua organização. O lab faz **somente plan**, com chamadas de leitura ao provider; não execute apply. Não reutilize credenciais ou recursos de produção.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`modules/bucket-seguro/main.tf`](modules/bucket-seguro/main.tf), [`main.tf`](main.tf).

## Observe e experimente

1. Abra `modules/bucket-seguro/main.tf`. Anote dez palavras para descrever sua responsabilidade e desenhe as entradas/saídas.
2. Confirme a sandbox com `aws sts get-caller-identity`, execute `terraform init` e rode `terraform plan`.
3. Passe `tags = { Aplicacao = "financeiro" }` no bloco da raiz. Confira se as tags mudaram e se os quatro controles de acesso público continuam verdadeiros.
4. Esboce, sem implementar, uma versão que aceite qualquer combinação de configuração. Justifique qual contrato é mais fácil de manter.

## Resultado esperado

O plan cria um bucket e um bloqueio de acesso, com as quatro proteções habilitadas. O consumidor personaliza tags, não a regra.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Classifique versionamento, logs e chave KMS como entrada, regra interna ou responsabilidade de outro módulo. Justifique as escolhas pelo consumidor.

## Diagnóstico

1. Quando é certo não criar módulo nenhum?
2. Que duplicação justifica um módulo?
3. Por que uma política deve ser regra interna, não flag?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

O lab não aplica nenhum plano; não há bucket para excluir e não há custo de recurso provisionado. Se salvou um plano, apague apenas o arquivo de plano local. Não rode destroy em uma conta para “limpar” um exercício que não aplicou nada.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
