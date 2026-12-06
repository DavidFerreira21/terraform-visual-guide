# 01.03 · Como ler HCL: blocos, argumentos e expressões

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Separar a estrutura de um bloco do valor calculado para um argumento.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Como ler HCL: blocos, argumentos e expressões" width="72%">

## 📖 Aula teórica

**HCL** significa *HashiCorp Configuration Language*. É a sintaxe em que você escreve os arquivos `.tf`. Antes de ler um exemplo completo, procure três coisas: o **bloco** (grupo de configuração), o **argumento** (nome seguido de `=`) e a **expressão** (o valor ou cálculo à direita do `=`). Em `nome = "logs"`, o nome é `nome` e a expressão é o texto `"logs"`.

## Leia de fora para dentro

Um bloco tem um tipo e, dependendo dele, rótulos. Dentro, argumentos associam um nome a uma expressão e blocos aninhados acrescentam estrutura. O *schema* do recurso é o conjunto de campos e tipos que o provider aceita para aquele recurso. Uma atribuição com `=` e um bloco com `{}` sem `=` não são intercambiáveis.

```hcl
resource "aws_s3_bucket" "app" {
  bucket_prefix = "tvg-${var.ambiente}-"
  tags = {
    Environment = var.ambiente
    ManagedBy   = "terraform"
  }
}
```

`resource` é o tipo do bloco, `aws_s3_bucket` indica o recurso do provider e `app` é o nome local. `tags` recebe uma expressão de objeto. Aspas delimitam strings, mas `${...}` interpola uma expressão. Fora de strings, use `var.ambiente` sem aspas para ler uma variável; `"var.ambiente"` seria texto literal.

`terraform fmt` corrige estilo; `terraform validate` acusa erros de configuração. Nenhum dos dois confirma se a credencial tem acesso à AWS nem se uma mudança é desejável.

## 🧪 Aplicação prática

[🧪 Lab 01.03 — Como ler HCL: blocos, argumentos e expressões](lab/README.md)

## ✅ Revisão do aprendizado

- Como você distingue um argumento com objeto de um bloco aninhado?
- Que valor resulta de escrever var.ambiente entre aspas, sem interpolação?
- O que validate pode detectar que fmt não pretende corrigir?

## 🔗 Referências oficiais

- [Terraform: sintaxe da configuração](https://developer.hashicorp.com/terraform/language/syntax/configuration)

---

[← Anatomia de um projeto Terraform](../anatomia-projeto/README.md) · [↑ Camada 01](../README.md) · [Providers e autenticação AWS →](../providers/README.md)
