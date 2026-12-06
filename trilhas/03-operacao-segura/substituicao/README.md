# Aula 03.08 · Substituição: o que nasce antes de quê?

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../moved/README.md) · [Próxima →](../prevent-destroy/README.md)

> **Objetivo:** Interpretar a ordem de substituição e reconhecer quando criar antes de destruir é inviável.

<img src="assets/infografico.webp" alt="O objeto antigo sai antes de o novo existir?" width="72%">

## 🎯 O problema

Uma alteração de atributo pode não ser aceita em um objeto já existente. Nesse caso, o Terraform precisa substituir. A ordem decide se objetos coexistem temporariamente ou se há uma janela sem nenhum.

Aqui você volta ao [símbolo de substituição visto no plan](../../01-fundamentos/ler-plan/README.md). O bloco `lifecycle` agrupa regras que controlam como o Terraform lida com o ciclo de vida de um recurso. Nesta aula você altera a ordem, não a necessidade de substituir.

## ⚙️ Como funciona

`create_before_destroy` muda a ordem quando possível; não resolve exigências de unicidade, limites de capacidade nem redirecionamento de tráfego. `-replace=ENDERECO` solicita nova instância por decisão do operador. Mesmo com ordem invertida, consumidores externos podem precisar de migração.

## 🧩 Exemplo interpretado

Com o mesmo nome de bucket S3, antigo e novo não podem coexistir. Um símbolo de criação antecipada não muda essa restrição da API. Uma migração com nome diferente implica revisar consumidores e dependências, e não só escolher a ordem de duas ações.

## 👀 O que observar

Leia `-/+` versus `+/-` com os comentários do plan. Não trate a diferença de símbolo como garantia de zero downtime.

## 🧪 Aplicação prática

[Lab 03.08](lab/README.md) · Force uma substituição local no plan e compare as duas ordens sem aplicar nenhuma.

## 🔎 Revisão

- O que fazer se o nome do objeto precisa ser único?
- Quando a substituição é decisão do provider e quando é do operador?
- O que ainda precisa migrar mesmo se o objeto novo nasce primeiro?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
