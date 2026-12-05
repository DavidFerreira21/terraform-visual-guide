# 🧪 Lab 01.03 · Como ler HCL: blocos, argumentos e expressões

[← Lab 01.02](../../anatomia-projeto/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.04 →](../../providers/lab/README.md)

## Objetivo e hipótese

Faça o ambiente mudar tanto em um nome calculado quanto na tag do exemplo. Não precisa familiaridade com um serviço AWS específico.

**Ambiente:** Terraform local; nenhuma chamada à AWS ou custo. Cópia nova desta pasta.

## Experimento

1. Leia [main.tf](main.tf) e marque o tipo do bloco, seus rótulos e dois argumentos. Anote o valor que o plan deve gerar para `nome`.
2. Rode `terraform init`, `terraform fmt`, `terraform validate` e `terraform plan`. Confira o objeto em `input`.
3. Altere o default de `ambiente` para `sandbox` e mude o argumento `nome` para produzir `tvg-sandbox-logs` **lendo a variável**, sem escrever o nome final fixo.
4. Rode novo plan. Como contraprova, coloque aspas ao redor de `var.ambiente` em `tags` e veja a diferença; reverta essa edição.

## Evidência e diagnóstico

- [ ] O `nome` e a tag Environment incorporam `sandbox` sem duplicar o valor da variável.
- Se o plan mostrar `var.ambiente` literalmente na tag, qual sintaxe causa isso?
- Se o parser acusar erro no argumento de objeto, as chaves estão balanceadas?
- Se a validação não encontrar a variável, o rótulo dela bate com a referência?

## Limpeza

Este roteiro só usa plan; nada foi criado. Não precisa rodar destroy. Você pode apagar a cópia temporária ao terminar.

## 🔗 Referência

- [Terraform: sintaxe da configuração](https://developer.hashicorp.com/terraform/language/syntax/configuration)
