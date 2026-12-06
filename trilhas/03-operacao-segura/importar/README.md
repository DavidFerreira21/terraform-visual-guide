# Aula 03.06 · Importação: assumir gestão de um recurso existente

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../refresh-only/README.md) · [Próxima →](../moved/README.md)

> **Objetivo:** Importar um bucket preexistente e revisar um plan sem reconfiguração indesejada.

<img src="assets/infografico.webp" alt="Como criar um vínculo sem criar outro recurso?" width="72%">

## 🎯 O problema

Infraestrutura já existe antes de virar IaC. Declarar o bloco sozinho manda criar; o Terraform precisa saber qual ID existente pertence a esse endereço.

## ⚙️ Como funciona

O bloco `import` é declarativo. `to` aponta para a instância de recurso e `id` é o identificador esperado pelo provider. Ajuste o HCL para representar a intenção antes de aplicar o plano. Não importe a mesma instância para dois endereços ou states.

## 🧩 Exemplo interpretado

Se `aws_s3_bucket.lab` descreve o bucket `tfvg-exemplo`, o bloco de importação usa `to = aws_s3_bucket.lab` e `id = "tfvg-exemplo"`. O ID é o identificador no provider; o endereço é onde o Terraform passa a acompanhar o objeto. Uma vez associado, mudar o nome no HCL já é outra operação.

## 👀 O que observar

Leia `will be imported` e as ações do resumo. Importar um bucket não importa automaticamente configuração de versionamento, ACL ou outros recursos gerenciados em blocos separados.

## 🧪 Aplicação prática

[Lab 03.06](lab/README.md) · Crie manualmente um bucket vazio próprio do lab e ligue-o ao endereço `aws_s3_bucket.lab`.

## 🔎 Revisão

- Por que um bloco resource sozinho não adota o objeto?
- Como distinguir a ação de import da de alteração no plan?
- Qual é o risco de importar o mesmo bucket em dois states?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/import)
