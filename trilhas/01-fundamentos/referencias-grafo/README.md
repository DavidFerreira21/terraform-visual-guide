# 01.06 · Referências entre recursos e grafo

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Prever a ordem de execução a partir de uma dependência declarada por referência.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Referências entre recursos e grafo" width="85%">

## 📖 Aula teórica

## Conecte dados em vez de duplicar nomes

O Terraform transforma referências em dependências. O **grafo** é o mapa dessas ligações: cada recurso é um ponto, e uma ligação diz quem precisa de um resultado de quem. Se B usa o ID criado por A, A vem primeiro. Em AWS, uma configuração de versionamento precisa do bucket a que pertence. Use seu identificador como entrada:

```hcl
resource "aws_s3_bucket_versioning" "aula" {
  bucket = aws_s3_bucket.aula.id

  versioning_configuration {
    status = "Enabled"
  }
}
```

Isso exige o ID do bucket e liga os dois nós do grafo. Se os blocos forem embaralhados ou separados em arquivos, a ligação continua. Por padrão, ações sem dependência podem progredir em paralelo.

`depends_on` é para um pré-requisito real que **não passa por nenhum argumento**, por exemplo uma operação que exige uma política já aplicada mas não usa seu ID. Não o use como substituto genérico de referências: dependências largas podem atrasar leituras e tornar mais valores desconhecidos no plan.

## 🧪 Aplicação prática

[🧪 Lab 01.06 — Referências entre recursos e grafo](lab/README.md)

## ✅ Revisão do aprendizado

- O que o versionamento recebe que cria essa dependência?
- Repetir um nome literal prova que é o mesmo recurso para o grafo?
- Quando você adicionaria depends_on sem estar mascarando uma entrada faltante?

## 🔗 Referências oficiais

- [Terraform: comando graph](https://developer.hashicorp.com/terraform/cli/commands/graph)

---

[← Resources vs. data sources](../resources-data-sources/README.md) · [↑ Camada 01](../README.md) · [Primeiro ciclo: init, fmt, validate, plan e apply →](../primeiro-ciclo/README.md)
