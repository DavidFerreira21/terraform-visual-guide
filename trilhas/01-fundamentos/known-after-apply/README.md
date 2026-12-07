# 01.10 · O que o Terraform só sabe depois do apply?

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Diferenciar um valor conhecido, um null deliberado e um valor ainda desconhecido no plan.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="O que o Terraform só sabe depois do apply?" width="72%">

## 📖 Aula teórica

## O valor tem um momento para aparecer

Um literal como `"sandbox"` é conhecido. `null` indica ausência de valor naquele ponto da expressão; o efeito em um argumento depende do schema e dos defaults. Já `(known after apply)` significa que a expressão **pode** produzir um valor, mas o leitor do plano ainda não consegue saber qual será. Um identificador gerado ao criar algo na AWS é o exemplo típico.

Comece sem repetição: se você declara um recurso que recebe seu identificador da API, o Terraform pode planejar a criação antes de saber o ID. Já um campo escrito como `null` não está esperando resposta da API; a configuração não forneceu um valor.

**Avançando um passo:** abaixo, `for_each` pede uma instância por chave; `primario` é o nome fixo da instância. `each.value` lê o valor ligado a essa chave. A [aula de count e for_each](../../02-codigo-reutilizavel/count-e-for-each/README.md) aprofunda essa escolha.

```hcl
resource "terraform_data" "consumidor" {
  for_each = { primario = terraform_data.origem.id }
  input    = each.value
}
```

Aqui a chave `primario` já é conhecida; o ID é só o valor. O endereço `terraform_data.consumidor["primario"]` pode aparecer no plan. Se o ID formasse o conjunto de chaves, o Terraform não conseguiria garantir quais instâncias planejar.

Não invente um ID de exemplo para substituir o que é dinâmico: preserve a referência e mantenha conhecidos os identificadores estruturais que a configuração realmente controla.

## 🧪 Aplicação prática

[🧪 Lab 01.10 — O que o Terraform só sabe depois do apply?](lab/README.md)

## ✅ Revisão do aprendizado

- Qual dos três casos representa ausência intencional?
- Por que o Terraform exige chaves de for_each conhecidas?
- Como usar um ID dinâmico sem tornar os endereços dinâmicos?

## 🔗 Referências oficiais

- [Terraform: limitações de for_each](https://developer.hashicorp.com/terraform/language/meta-arguments/for_each)

---

[← Como ler um plan](../ler-plan/README.md) · [↑ Camada 01](../README.md) · [Código, state e infraestrutura real →](../codigo-state-real/README.md)
