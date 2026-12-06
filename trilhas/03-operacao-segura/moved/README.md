# Aula 03.07 · Refatoração: mudar o endereço sem trocar o objeto

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../importar/README.md) · [Próxima →](../substituicao/README.md)

> **Objetivo:** Renomear um recurso e demonstrar que o mesmo ID permanece no state.

<img src="assets/infografico.webp" alt="Como renomear um endereço sem recriar nada?" width="72%">

## 🎯 O problema

O endereço é parte do vínculo. Trocar o rótulo no HCL sem explicar a relação pode parecer ao Terraform uma remoção e uma criação.

**Refatorar** é mudar como o código está organizado sem mudar o resultado que ele entrega. Aqui a mudança é apenas no endereço (o nome que o Terraform usa no state), e não no ID que identifica o objeto. Compare com [importar](../importar/README.md): importar cria um vínculo que não existia; `moved` renomeia um vínculo existente.

## ⚙️ Como funciona

Um bloco `moved` informa `from` e `to`. A origem precisa ser o endereço já gerenciado e o destino a nova declaração. Planeje a refatoração separadamente de alterações operacionais. Em módulo já consumido, preserve a cadeia de migração enquanto ainda houver versões antigas que dependem dela.

## 🧩 Exemplo interpretado

Com `from = terraform_data.lab` e `to = terraform_data.renamed`, o objeto local pode ir para o endereço novo preservando seu ID. Se você lê apenas zero criações e zero destruições, ainda falta conferir se o endereço antigo foi realmente associado ao novo no state.

## 👀 O que observar

Compare dois plans, um com o rename puro e outro com o moved. Nenhum plano com recriação deve ser aplicado neste exercício.

## 🧪 Aplicação prática

[Lab 03.07](lab/README.md) · Renomeie o surrogate local de `lab` para `renamed`, preservando o ID.

## 🔎 Revisão

- Qual é a diferença entre o rótulo Terraform e o ID real?
- Como verificar que a troca não recriou o recurso?
- Por que manter moved num módulo distribuído?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/modules/develop/refactoring)
