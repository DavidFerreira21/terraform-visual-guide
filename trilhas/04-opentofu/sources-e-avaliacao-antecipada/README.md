# 04.04 · O que o init precisa saber?

[← Anterior](../criptografia-nativa/README.md) · [↑ Camada 04](../README.md) · [🧪 Lab 04.04](lab/README.md) · [Próxima: providers por região →](../provedores-por-regiao/README.md)

<img src="assets/infografico.webp" alt="Uma entrada conhecida no init seleciona o módulo antes do plan" width="72%">

**Objetivo:** usar uma entrada conhecida na inicialização para escolher o source de um módulo, e reconhecer como a sintaxe difere entre as versões testadas.

Em [consumir um módulo](../../02-codigo-reutilizavel/consumir-modulo/README.md), `source` era um caminho fixo. Agora o caminho pode ser calculado, desde que todos os valores usados no cálculo já existam quando o `init` roda. Isso retoma a diferença entre um valor configurado e um ID [conhecido só depois do apply](../../01-fundamentos/known-after-apply/README.md).

## Resolver antes de planejar

O `init` precisa descobrir a origem de um módulo para poder instalá-lo. Por isso, a informação não pode depender de um ID que só será definido durante o apply. Se escolhemos entre dois módulos locais de S3 no código, a variável de seleção deve estar pronta antes de o motor enxergar os recursos.

No **OpenTofu 1.13.11**, o source do lab pode referenciar um `local` formado a partir de uma variável de entrada comum:

```hcl
locals {
  caminho = "./modules/s3-${var.variante}"
}

module "bucket" {
  source = local.caminho
}
```

O **Terraform 1.17.2** também suporta expressões conhecidas cedo. Nesse mesmo exemplo ele exige que a variável de entrada referenciada declare `const = true`. Sem isso o init falha; com isso, ambos selecionam o mesmo módulo no teste, cada um com sua configuração. Não diga que Terraform nunca aceita expressões em sources: isso depende da versão e do que a expressão referencia.

Em ambos, mude a seleção e execute init novamente antes de planejar. Se um source vier de fora, fixe origens e versões confiáveis; usar uma variável não é motivo pra aceitar origem arbitrária de quem não pode decidir a dependência.

## Outra diferença que vale reconhecer

OpenTofu também permite iterar configurações de provider com `for_each` em uma configuração com alias, útil para declarar uma instância do provider AWS por região. Essa é outra regra de avaliação, não uma exigência pra este lab. Você vai testar essa diferença na [próxima aula, providers por região](../provedores-por-regiao/README.md).

## Revise

1. Por que um valor produzido por um recurso não serve pra decidir o source no init?
2. O que mudou entre as duas cópias do teste? O que continuou igual?
3. Se o time ainda usa outro par de versões, como descobrir se o exemplo é portátil?

## Referências oficiais

- [OpenTofu: expressões em module sources](https://opentofu.org/docs/v1.13/language/modules/sources/)
- [Terraform: expressões de source e version](https://developer.hashicorp.com/terraform/language/modules/configuration#source-and-version-expressions)
- [OpenTofu: configuração e iteração de providers](https://opentofu.org/docs/v1.13/language/providers/configuration/)
