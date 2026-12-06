# Aula 03.09 · Prevent destroy: proteção declarada, não trava global

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../substituicao/README.md) · [Próxima →](../ignore-changes/README.md)

> **Objetivo:** Comprovar que a proteção bloqueia uma destruição enquanto o bloco está no código e identificar seu limite.

<img src="assets/infografico.webp" alt="Onde a proteção contra destruição vale?" width="85%">

## 🎯 O problema

Um recurso importante precisa de revisão extra antes de ser destruído. Uma proteção local ajuda a barrar um erro de operação, mas não deve ser confundida com um controle central do serviço.

## ⚙️ Como funciona

`prevent_destroy = true` rege planos que têm acesso ao bloco do recurso. Se você apagar a própria declaração, a proteção deixa de estar presente; o recurso ainda está no state e uma remoção pode voltar a aparecer. A proteção também não impede exclusão via console ou API.

## 🧩 Exemplo interpretado

Com a declaração presente e protegida, `terraform plan -destroy` falha em vez de gerar o plano. Com a declaração removida do HCL, em uma cópia de lab, o plan normal pode propor exclusão daquele endereço. Esse contraste mostra por que a proteção não é uma política global.

## 👀 O que observar

A falha de plan é o resultado esperado no primeiro experimento. Não desabilite proteções num ambiente real só para concluir um lab.

## 🧪 Aplicação prática

[Lab 03.09](lab/README.md) · Veja a proteção parar o plano e depois demonstre, sem aplicar, a lacuna quando a declaração some.

## 🔎 Revisão

- O que acontece se o recurso sai do HCL?
- Por que o console AWS não obedece a esse campo?
- Que controles adicionais fariam sentido para um recurso crítico?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
