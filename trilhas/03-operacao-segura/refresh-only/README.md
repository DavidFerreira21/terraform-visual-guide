# Aula 03.05 · Refresh-only: atualizar a visão, não o recurso

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../detectar-drift/README.md) · [Próxima →](../importar/README.md)

> **Objetivo:** Comparar os dois modos de plan no mesmo drift e explicar por que um apply de refresh não muda a intenção.

<img src="assets/infografico.webp" alt="Em qual direção a mudança vai?" width="72%">

## 🎯 O problema

O Terraform pode estar com um snapshot antigo, mas o operador quer registrar o que existe agora sem enviar alterações ao recurso. Esse é o caso de refresh-only, não o de corrigir drift no objeto.

Volte ao caso de [drift](../detectar-drift/README.md). Há duas decisões diferentes: corrigir o recurso ou apenas registrar o que a leitura encontrou. Nesta aula você pratica a segunda. Após a gravação, seu código continua declarando a intenção anterior.

## ⚙️ Como funciona

`plan -refresh-only` propõe atualizar state e outputs para refletir o ambiente, sem propor reconfiguração da infraestrutura. Só aplicar o plano de refresh persiste essa visão. O HCL continua igual; um plan normal posterior ainda pode propor restaurar o estado desejado.

## 🧩 Exemplo interpretado

Tag desejada é `original`, tag observada é `manual`. O plan normal propõe mudar a AWS para `original`. Um apply do plano de refresh-only grava `manual` no state, mas deixa na AWS a tag `manual` e, no HCL, a intenção `original`.

## 👀 O que observar

Se a identidade não tiver acesso de leitura, espere diagnóstico, não uma confirmação confiável do estado remoto. Trate um refresh que sugere desaparecimento de objetos como um sinal para confirmar conta e região.

## 🧪 Aplicação prática

[Lab 03.05](lab/README.md) · Compare os modos de plan para a mesma mudança de tag.

## 🔎 Revisão

- O que é atualizado ao aplicar um plano refresh-only?
- Por que um plan normal ainda pode ter mudanças depois dele?
- Qual é o efeito de apenas executar o plan de refresh, sem aplicar?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/cli/commands/plan)
