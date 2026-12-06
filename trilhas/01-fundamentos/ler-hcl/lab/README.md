# 🧪 Lab 01.03 · Como ler HCL: blocos, argumentos e expressões

[← Lab 01.02](../../anatomia-projeto/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.04 →](../../providers/lab/README.md)

## Objetivo e hipótese

Faça o ambiente mudar tanto em um nome calculado quanto na tag do exemplo. Não precisa familiaridade com um serviço AWS específico.

**Ambiente:** Terraform local; nenhuma chamada à AWS ou custo. Cópia nova desta pasta.

## 1 · Faça uma previsão e confira

Abra no terminal a cópia de `trilhas/01-fundamentos/ler-hcl/lab`. No [main.tf](main.tf), localize o bloco `resource`, seus rótulos (`terraform_data` e `hcl`) e o argumento `input`. Antes de rodar o plan, tente prever o valor de `nome`.

```bash
terraform init
terraform fmt
terraform validate
terraform plan
```

Dentro de `input`, espere `nome = "tvg-dev"` e `Environment = "dev"`. Essa é só a proposta. Não rode apply.

## 2 · Mude a entrada, não fixe o resultado

Troque o valor padrão (`default`) de `ambiente` para `"sandbox"`. Na expressão de `nome`, mantenha a referência `${var.ambiente}` e acrescente o sufixo `-logs` depois da chave. Rode `terraform plan` e procure `tvg-sandbox-logs` e a tag `Environment = "sandbox"`.

Agora, só dentro de `tags`, troque `Environment = var.ambiente` por `Environment = "var.ambiente"`. Rode o plan. A tag passa a conter o texto literal `var.ambiente`; o nome calculado não muda. Desfaça as aspas ao terminar.

## Evidência e diagnóstico

- [ ] O `nome` e a tag Environment incorporam `sandbox` sem duplicar o valor da variável.
- Se o plan mostrar `var.ambiente` literalmente na tag, qual sintaxe causa isso?
- Se o parser acusar erro no argumento de objeto, as chaves estão balanceadas?
- Se a validação não encontrar a variável, o rótulo dela bate com a referência?

## Limpeza

Este roteiro só usa plan; nada foi criado. Não precisa rodar destroy. Você pode apagar a cópia temporária ao terminar.

## 🔗 Referência

- [Terraform: sintaxe da configuração](https://developer.hashicorp.com/terraform/language/syntax/configuration)
