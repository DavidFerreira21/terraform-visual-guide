# 02.08 · Blocos dynamic

[← Aula anterior](../count-e-for-each/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.08](lab/README.md) · [Próxima aula →](../consumir-modulo/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como gerar vários blocos dentro de um recurso?" width="85%">

## Como gerar vários blocos dentro de um recurso?

Um bloco `dynamic` transforma uma coleção em blocos filhos que o schema do provider já aceita. Por exemplo, dois IDs de regra geram dois blocos `rule` dentro de uma só configuração de lifecycle S3. Não são dois recursos com endereços independentes.

Leia um `dynamic` em três partes: o rótulo é o nome do bloco a gerar, `for_each` fornece os itens e `content` descreve o bloco para cada item. Em `dynamic "rule"`, `rule.key` e `rule.value` permitem usar a chave e o valor daquele item. Diferente do `for_each` no próprio recurso, aqui ainda existe **uma** configuração S3.

## Leia o desenho

- **Coleção**: Dois IDs de regra.
- **dynamic rule**: Um bloco por item.
- **Recurso**: Uma configuração S3.

### Exemplo interpretado

Em `dynamic "rule"`, `rule.key` vem da chave do mapa e vira o ID da regra. O conteúdo gerado ainda precisa ser aceito como um bloco rule pelo provider AWS.

## O que observar na prática

`dynamic` não cria argumentos de meta-configuração como `lifecycle` e não substitui expressões simples. Evite usá-lo para esconder tudo que existe no schema, ou para gerenciar partes que deveriam ser recursos independentes.

## Pratique a ideia

[Abra o Lab 02.08](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que o endereço do recurso não é multiplicado?
2. De onde vêm rule.key e rule.value?
3. Em que ponto o schema do provider limita o dynamic?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/dynamic-blocks)
