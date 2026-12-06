# 02.02 · Tipos e valores padrão

[← Aula anterior](../precedencia-variaveis/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.02](lab/README.md) · [Próxima aula →](../validar-entradas/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Que forma a entrada deve ter?" width="72%">

## Que forma a entrada deve ter?

Um tipo descreve a forma de um valor. Uma lista tem ordem, um conjunto não usa posição e descarta duplicatas, e um mapa indexa valores homogêneos por texto. Já um objeto tem campos nomeados e pode combinar tipos. Escolher a forma certa deixa o contrato explícito.

Uma **string** é texto (`"dev"`), um **number** é um número (`2`), e um **bool** é verdadeiro ou falso (`true`/`false`). As coleções agrupam esses valores: a lista `["dev", "prod"]` usa posições, e um mapa como `{dev = "leste", prod = "oeste"}` usa nomes (chaves) para consultar valores. Um **objeto** pode combinar formas, por exemplo `{nome = "dev", ativo = true}`.

## Leia o desenho

- **Entrada**: Objeto de configuração.
- **Forma**: Tipos de cada campo.
- **Atributo opcional**: Default quando omitido.

### Exemplo interpretado

Por exemplo, `optional(set(string), ["us-east-1"])` diz que a região padrão é um conjunto de uma entrada. Acrescentar a mesma região duas vezes não cria uma segunda entrada no conjunto.

## O que observar na prática

Um default na variável atende à ausência da entrada inteira. `optional(..., valor)` atende à ausência de um atributo de objeto. Omitir o objeto não é o mesmo que enviá-lo parcialmente; `null` também tem comportamento próprio (veja `nullable` na documentação).

## Pratique a ideia

[Abra o Lab 02.02](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Quando um set é melhor que uma lista?
2. Qual a diferença entre um mapa e um objeto?
3. Que default preenche tags quando você passa apenas prefixo?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/type-constraints)
