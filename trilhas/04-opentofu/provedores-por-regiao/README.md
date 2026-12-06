# 04.05 · Providers por região com for_each

[← Aula anterior](../sources-e-avaliacao-antecipada/README.md) · [↑ Camada 04](../README.md) · [🧪 Lab 04.05](lab/README.md) · [Próxima aula →](../recursos-opcionais/README.md)

<img src="assets/infografico.webp" alt="Uma configuração por chave Retire os recursos antes da configuração de provider." width="85%">

**Objetivo:** Escolha uma configuração AWS por região sem repetir um bloco para cada uma.

## Uma chave escolhe uma configuração

Na [aula de aliases](../../02-codigo-reutilizavel/providers-aliases/README.md) você escreveu configurações como `aws.oeste` para dizer **como** o mesmo plugin AWS deve operar. Desde o [OpenTofu 1.9](https://opentofu.org/blog/opentofu-1-9-0/), o bloco comum `provider` pode combinar `alias` e `for_each`. Em vez de escrever um bloco por região, declare o conjunto de regiões e use a mesma chave para escolher a configuração e o recurso.

```hcl
provider "aws" {
  alias    = "por_regiao"
  for_each = var.regioes_configuradas
  region   = each.key
}

resource "aws_s3_bucket" "exemplo" {
  for_each      = var.regioes_ativas
  provider      = aws.por_regiao[each.key]
  bucket_prefix = "guia-tofu-"
}
```

Com `sa-east-1` e `us-east-1`, o bloco de provider declara duas **configurações** do mesmo plugin. O recurso com a chave `sa-east-1` escolhe a configuração da mesma chave. A lista de chaves precisa ser calculável sem depender de recursos ou data sources. Uma região ativa também precisa estar no conjunto de regiões configuradas. A configuração **padrão**, sem alias, continua sendo uma única configuração.

## Onde os motores diferem

O exemplo é de um módulo comum com arquivos `.tf`. No par testado, Terraform rejeita `for_each` nesse bloco de provider. **HCP Terraform Stacks** tem outra sintaxe, em arquivos `.tfcomponent.hcl`, na qual provider pode ser iterado. Não confunda os dois contextos.

## Atenção ao remover uma região

Para remover uma instância gerenciada, o OpenTofu ainda precisa da configuração de provider que a gerenciava. No código real, mantenha chaves distintas para regiões configuradas e recursos ativos. Remova os recursos da região e confira o plano e a execução primeiro; só depois retire a configuração do provider. Não apague a chave dos dois lados no mesmo passo esperando que o OpenTofu adivinhe como concluir a remoção.

## Pratique a ideia

[Abra o Lab 04.05](lab/README.md) para comparar os dois motores com Terraform **1.17.2** e OpenTofu **1.13.11**.

## Referências oficiais

- [OpenTofu: configuração iterada de provider](https://opentofu.org/docs/v1.13/language/providers/configuration/)
- [Terraform: providers em HCP Stacks](https://developer.hashicorp.com/terraform/language/block/stack/tfcomponent/provider)
