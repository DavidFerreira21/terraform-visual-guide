# Aula 03.12 · Falha no apply: o sucesso não é tudo ou nada

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../removed/README.md) · [Próxima →](../recuperar-state/README.md)

> **Objetivo:** Provocar uma falha depois de uma primeira ação e recuperar com um novo plan baseado no state atualizado.

<img src="assets/infografico.webp" alt="O que já mudou se o apply falha no meio?" width="85%">

## 🎯 O problema

Um apply executa operações do grafo; não é uma transação que desfaz automaticamente tudo se uma delas falhar. Uma falha parcial requer investigação do que aconteceu.

## ⚙️ Como funciona

O Terraform normalmente atualiza state para objetos concluídos, e uma instância pode ficar marcada para substituição após falha num provisioner de criação. Em falhas reais, APIs podem ter feito algo antes de retornar erro. Confirme o state e o ambiente antes de decidir o próximo passo.

**Transação**, aqui, seria tudo dar certo ou tudo ser desfeito. O apply não promete isso. Um **provisioner** executa uma ação auxiliar durante o ciclo de um recurso, como um comando local. Neste exercício ele serve só para provocar a falha sem depender de um serviço externo.

## 🧩 Exemplo interpretado

A primeira operação produz um identificador; a segunda parte desse resultado, mas falha com uma mensagem deliberada. A primeira ainda aparece em `terraform state show`. Ao corrigir a segunda, espere que o plan novo atue nela e não conflite com a ação já concluída.

## 👀 O que observar

Este lab usa um provisioner apenas para simular falha controlada, não para recomendar provisioners como padrão. Verifique a primeira ação registrada e as ações propostas no novo plano.

## 🧪 Aplicação prática

[Lab 03.12](lab/README.md) · Faça uma segunda ação falhar de propósito, depois conclua sem repetir a primeira ação.

## 🔎 Revisão

- A primeira ação foi revertida automaticamente?
- O que é necessário conferir antes de rodar outro apply?
- Por que gerar novo plan após corrigir a causa?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/cli/commands/apply)
