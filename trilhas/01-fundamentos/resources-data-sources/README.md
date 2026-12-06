# 01.05 · Resources vs. data sources

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Distinguir uma declaração que gerencia o ciclo de vida de uma consulta a informação existente.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Resources vs. data sources" width="72%">

## 📖 Aula teórica

## O que entra no ciclo de vida?

“De qual conta eu estou falando?” é uma **consulta**. “Quero que exista um bucket de relatórios” é uma **declaração de gestão**. A primeira devolve dados; a segunda passa a acompanhar o recurso que criar ou importar.

`resource` declara algo que o provider vai gerenciar: criar, atualizar, substituir ou excluir, conforme a configuração e o state. `data` consulta informação existente e entrega atributos para expressões. Uma leitura pode usar API e exigir permissão; não é criação.

```hcl
data "aws_caller_identity" "atual" {}

resource "aws_s3_bucket" "relatorios" {
  bucket_prefix = "tvg-consulta-"
  tags = {
    Account = data.aws_caller_identity.atual.account_id
  }
}
```

Aqui a consulta informa uma tag. Ela não gerencia a conta AWS. Ao revisar um plano, procure os endereços: `data.aws_caller_identity.atual` se refere à leitura; `aws_s3_bucket.relatorios` é um recurso gerenciado. Se uma consulta depender de um atributo ainda indisponível, pode ficar para o apply.

Um recurso já existente não passa a ser gerenciado pela simples troca de `data` por `resource`. A importação liga o objeto correto ao state, assunto da terceira camada.

## 🧪 Aplicação prática

[🧪 Lab 01.05 — Resources vs. data sources](lab/README.md)

## ✅ Revisão do aprendizado

- Uma data source autoriza excluir o objeto consultado no destroy?
- Que fato faria uma leitura ser adiada até o apply?
- Como diferenciar ler um bucket existente de assumir sua gestão?

## 🔗 Referências oficiais

- [Terraform: data sources](https://developer.hashicorp.com/terraform/language/data-sources)

---

[← Providers e autenticação AWS](../providers/README.md) · [↑ Camada 01](../README.md) · [Referências entre recursos e grafo →](../referencias-grafo/README.md)
