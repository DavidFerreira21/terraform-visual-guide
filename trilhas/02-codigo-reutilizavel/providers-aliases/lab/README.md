# Lab 02.13 · Configurações de provider e aliases

[← Aula 02.13](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Qual região recebe cada módulo? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Use somente uma conta AWS de sandbox e um perfil já configurado pela sua organização. O lab faz **somente plan**, com chamadas de leitura ao provider; não execute apply. Não reutilize credenciais ou recursos de produção.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`modules/bucket/main.tf`](modules/bucket/main.tf), [`main.tf`](main.tf).

## Observe e experimente

1. Confirme a conta de sandbox e a disponibilidade das regiões leste e oeste. Rode `terraform init`.
2. Antes de editar, rode `terraform plan -out=antes.tfplan`; no grafo, confira que os módulos usam a configuração padrão.
3. Em module.oeste, acrescente `providers = { aws = aws.oeste }`. Rode `terraform validate` e `terraform graph`.
4. Execute novo `terraform plan` e confirme a associação do provider no grafo. Não use o output do bucket como prova de região e não aplique.

## Resultado esperado

O grafo da configuração corrigida liga module.oeste ao provider de alias oeste e mantém module.leste no provider padrão.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Explique como a chamada mudaria se, em vez de um alias AWS, a raiz também tivesse um provider Kubernetes para outra função. Não suba um cluster.

## Diagnóstico

1. Qual artefato fornece evidência da associação?
2. Alias muda o plugin ou sua configuração?
3. Onde fica a configuração específica de região?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

O lab não aplica nenhum plano; não há bucket para excluir e não há custo de recurso provisionado. Se salvou um plano, apague apenas o arquivo de plano local. Não rode destroy em uma conta para “limpar” um exercício que não aplicou nada.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/providers)
