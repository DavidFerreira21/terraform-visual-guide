# 02.13 · Configurações de provider e aliases

[← Aula anterior](../compor-modulos/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.13](lab/README.md) · [Próxima aula →](../versoes-e-lockfile/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Qual região recebe cada módulo?" width="72%">

## Qual região recebe cada módulo?

O nome de origem do provider identifica um plugin, como hashicorp/aws. Uma configuração informa como esse plugin opera. A raiz pode ter uma configuração padrão e outras com alias. O módulo filho declara o plugin de que precisa, e a raiz indica qual configuração ele recebe.

Um **alias** é um apelido para uma segunda configuração do mesmo plugin, não uma segunda instalação. Por exemplo, no bloco `provider "aws"` com `alias = "oeste"`, a raiz passa a poder referenciá-lo como `aws.oeste`. O mapa `providers` na chamada liga o nome que o filho espera à configuração que a raiz escolheu.

## Leia o desenho

- **Configuração padrão**: AWS em us-east-1.
- **Configuração com alias**: AWS em us-west-2.
- **Módulo filho**: A raiz decide qual recebe.

### Exemplo interpretado

`providers = { aws = aws.oeste }` traduz “o provider chamado aws dentro do filho usa a configuração aws.oeste definida pela raiz”. O filho não precisa conhecer o nome oeste.

## O que observar na prática

Aliases podem representar regiões ou contas. A troca não move recursos reais automaticamente; a proveniência do state precisa ser considerada. Este lab usa a mesma sandbox em duas regiões e para no plan.

## Pratique a ideia

[Abra o Lab 02.13](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Alias muda o plugin ou sua configuração?
2. Onde fica a configuração específica de região?
3. Qual artefato fornece evidência da associação?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/providers)
