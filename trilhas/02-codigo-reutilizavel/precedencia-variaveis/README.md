# 02.01 · Fontes e precedência de variáveis

[Camada 02](../README.md) · [🧪 Lab 02.01](lab/README.md) · [Próxima aula →](../tipos-e-defaults/README.md)

<img src="assets/infografico.webp" alt="Infográfico: De onde vem o valor efetivo?" width="85%">

## De onde vem o valor efetivo?

Uma variável de entrada é um parâmetro da raiz, não um lugar onde se guarda a configuração da AWS. O nome pode ser declarado uma vez e receber valores distintos por ambiente. Se duas fontes atribuem o mesmo parâmetro, o Terraform não mescla os valores: usa o da fonte com maior precedência.

## Leia o desenho

- **Default**: Azul se nada sobrescrever.
- **Ambiente**: TF_VAR_ambiente.
- **Arquivos**: terraform.tfvars.
- **CLI**: -var vence neste exemplo.

### Exemplo interpretado

Compare `TF_VAR_ambiente=qa` com `terraform plan -var=ambiente=prod`: o primeiro fornece um valor pelo ambiente; o segundo dá uma instrução explícita para aquela execução.

## O que observar na prática

Entre as fontes usadas aqui, a ordem crescente é default, ambiente, arquivos automáticos e opções explícitas. Arquivos automáticos e argumentos da CLI também têm ordenação. O HCP Terraform tem regras próprias e não é necessário neste lab. Não coloque segredos nos exemplos de `.tfvars`.

## Pratique a ideia

[Abra o Lab 02.01](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Qual fonte vence ambiente e arquivo automático?
2. Trocar a ordem dos argumentos explícitos pode mudar o resultado?
3. Por que não devemos cadastrar um segredo em terraform.tfvars?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/values/variables)
