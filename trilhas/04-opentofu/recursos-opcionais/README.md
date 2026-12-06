# 04.06 · Recursos opcionais com enabled

[← Aula anterior](../provedores-por-regiao/README.md) · [↑ Camada 04](../README.md) · [🧪 Lab 04.06](lab/README.md) · [Próxima aula →](../recorte-com-exclude/README.md)

<img src="assets/infografico.webp" alt="Uma condição, uma instância Desativar não é pausar. Revise o plan." width="85%">

**Objetivo:** Escolha se uma única instância deve existir, sem transformá-la numa lista de um item.

## Um interruptor para uma única instância

Na [aula sobre count](../../02-codigo-reutilizavel/count-e-for-each/README.md), uma opção para criar zero ou um recurso era `count = var.ativar ? 1 : 0`. Isso funciona, mas o endereço passa a ter índice: `terraform_data.exemplo[0]`. No OpenTofu 1.11 ou posterior, para uma única instância, você pode colocar `enabled` em `lifecycle`.

```hcl
resource "terraform_data" "exemplo" {
  input = "recurso opcional"

  lifecycle {
    enabled = var.ativar
  }
}
```

Se `var.ativar` é `true`, o recurso tem endereço `terraform_data.exemplo`, sem índice. Se for `false`, o recurso não entra como criação e a referência vale `null`. Para ler seu `input` use um teste explícito, como `terraform_data.exemplo == null ? "desligado" : terraform_data.exemplo.input`. O interruptor precisa ser um booleano conhecido durante o plan e não pode ser combinado com `count` ou `for_each` no mesmo bloco.

## Onde os motores diferem

No Terraform 1.17.2, `lifecycle.enabled` não é aceito; o exemplo equivalente usa `count`. O teste não depende do provider AWS: a diferença está na linguagem que o motor interpreta.

## Desligar não é pausar

Se a instância já existe, trocar para `false` pode **planejar sua destruição**. Não use como pausa nem como jeito de tirar um objeto do state sem apagá-lo. Antes de migrar um módulo já usado de `count` para `enabled`, revise os endereços e o plano; não presuma que toda refatoração preservou o objeto.

## Pratique a ideia

[Abra o Lab 04.06](lab/README.md) para comparar os dois motores com Terraform **1.17.2** e OpenTofu **1.13.11**.

## Referências oficiais

- [OpenTofu: enabled](https://opentofu.org/docs/v1.13/language/meta-arguments/enabled/)
- [Terraform: count](https://developer.hashicorp.com/terraform/language/meta-arguments/count)
