# Aula 03.01 · State remoto: onde fica o vínculo com a infraestrutura?

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [Próxima →](../locking/README.md)

> **Objetivo:** Migrar um state local para um backend S3 e demonstrar que o próximo plan não recria o recurso.

<img src="assets/infografico.webp" alt="O que muda quando o state vai para o S3?" width="85%">

## 🎯 O problema

Quando o state fica só no notebook, outra pessoa pode não ver o vínculo que associa o endereço no código ao objeto já criado. Um backend compartilhado resolve a localização desse vínculo; não muda o provider.

Na [aula de código, state e infraestrutura real](../../01-fundamentos/codigo-state-real/README.md), o vínculo ficou no arquivo local. O **backend** define onde e como esse registro fica guardado. No S3, o **bucket** guarda objetos, e a **chave** é o nome completo daquele objeto. Migrar esse arquivo não move o recurso da AWS e não muda a configuração do provider.

## ⚙️ Como funciona

`init` configura o backend; `init -migrate-state` tenta copiar state entre o backend antigo e o novo. `-reconfigure` reaponta a configuração sem fazer essa migração. O backend S3 resolve endereço por bucket e chave, e usa credenciais separadas da configuração do provider; nunca suponha que a restrição de conta do provider também valida o backend.

## 🧩 Exemplo interpretado

O endereço `terraform_data.lab` pode começar em `./terraform.tfstate` e depois aparecer em `s3://BUCKET/execucao/03.01/terraform.tfstate`. Esse segundo caminho é o do snapshot, não um endereço para o recurso. O marcador que demonstra a migração é o mesmo ID nos dois backends.

## 👀 O que observar

Compare a lista de endereços e o plano após migrar. Um plan de criação para um recurso já existente é sinal para parar e conferir bucket, chave, workspace e conta.

## 🧪 Aplicação prática

[Lab 03.01](lab/README.md) · Preserve o endereço e o ID de um `terraform_data` ao trocar de backend.

## 🔎 Revisão

- Por que copiar só o HCL não preserva o vínculo?
- Por que usar migrate-state em vez de reconfigure?
- Que evidência separa uma migração de backend de uma recriação de recurso?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/backend/s3)
