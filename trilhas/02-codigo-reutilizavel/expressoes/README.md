# 02.05 · Transformar dados com expressões

[← Aula anterior](../locals-e-outputs/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.05](lab/README.md) · [Próxima aula →](../funcoes/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como derivar outra forma dos dados?" width="85%">

## Como derivar outra forma dos dados?

Expressões transformam dados sem alterar os recursos por si só. Um `for` mapeia ou filtra elementos; uma condicional retorna um entre dois valores; um splat projeta um mesmo atributo sobre uma sequência. Por exemplo, uma coleção de descrições de ambientes pode virar um mapa de nomes de buckets.

Na expressão com `for`, `a` é um nome temporário para cada ambiente, `a.nome` é o valor que entra na nova lista e `if a.ativo` é o filtro. No exemplo do desenho, se QA estiver inativo, o `for` retorna dev e prod; o `[*]` (*splat*) continua lendo os nomes de todos. Uma condicional usa `condição ? valor_se_sim : valor_se_não`.

## Leia o desenho

- **Entrada**: Descrições dos ambientes.
- **Expressão**: Selecionar e projetar.
- **Saída**: Nomes e tags calculados.

### Exemplo interpretado

Compare `[for a in local.ambientes : a.nome if a.ativo]` com `local.ambientes[*].nome`. As duas expressões projetam nomes; apenas a primeira inclui um critério para remover itens.

## O que observar na prática

Não esconda filtros de negócio num encadeamento ilegível. O splat funciona bem com listas e tuplas; para um mapa, escreva um `for` que explicite valores e chaves. Ramos de uma condicional precisam ter tipos compatíveis.

## Pratique a ideia

[Abra o Lab 02.05](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Que expressão filtra e qual apenas projeta?
2. Por que prod recebe outro valor?
3. Quando um for é mais expressivo que um splat?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/for)
