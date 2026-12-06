# Aula 03.10 · Ignore changes: quem tem a palavra sobre este campo?

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../prevent-destroy/README.md) · [Próxima →](../removed/README.md)

> **Objetivo:** Mostrar o efeito de ignorar apenas uma tag que um segundo sistema está autorizado a escrever.

<img src="assets/infografico.webp" alt="Quando outro sistema pode gerir um atributo?" width="72%">

## 🎯 O problema

Dois controladores podem brigar pelo mesmo campo. Ignorar o campo explicitamente pode eliminar a disputa, mas também tira um sinal útil do plan.

## ⚙️ Como funciona

`ignore_changes` mantém a configuração para a criação e ignora os caminhos informados nas atualizações. Prefira um caminho estreito, como `tags["Mode"]`, a ignorar todas as tags ou todos os atributos. Isso não autoriza o segundo sistema e não define sua política.

## 🧩 Exemplo interpretado

`ignore_changes = [tags["Mode"]]` tolera mudanças externas de Mode em updates. Uma mudança em Guide ainda gera diff. Se a regra fosse colocada sobre todo o mapa `tags`, as duas deixariam de ser corrigidas nesse fluxo.

## 👀 O que observar

Compare o plan no mesmo estado real com e sem a regra, então altere uma segunda tag no código para confirmar que a gestão restante não foi desativada.

## 🧪 Aplicação prática

[Lab 03.10](lab/README.md) · Permita que o console simule o sistema autorizado a gerir somente a tag Mode.

## 🔎 Revisão

- Quem deve detectar desvios no campo ignorado?
- A configuração inicial do campo ainda é usada na criação?
- Como provar que as outras tags continuam sendo geridas?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
