# 02.06 · Funções: achar, escolher e testar

[← Aula anterior](../expressoes/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.06](lab/README.md) · [Próxima aula →](../count-e-for-each/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como descobrir a função certa sem decorar?" width="85%">

## O que é uma função?

Uma **função** recebe valores, chamados **argumentos**, e devolve um resultado. Em `length(["api", "web"])`, `length` é o nome, a lista dentro dos parênteses é o argumento e `2` é o retorno. A expressão calcula um valor: não cria recursos por si só.

## Como encontrar a função certa

1. Diga o que entra e o que deve sair. No desenho entram dois mapas (conjuntos de chaves e valores) de tags AWS; queremos receber um só.
2. Abra o [catálogo oficial de funções](https://developer.hashicorp.com/terraform/language/functions). Para juntar mapas, procure a categoria de coleções. Abra [a página de `merge`](https://developer.hashicorp.com/terraform/language/functions/merge).
3. Leia a **assinatura**: ela informa quais argumentos a função aceita. Veja a regra para chaves repetidas e teste antes de usar no arquivo.

Na [pasta do lab](lab/README.md), rode `terraform init` e depois `terraform console`. O console é um prompt para avaliar expressões sem executar um apply. Digite a linha depois do `>` e observe o retorno:

```text
> merge({Equipe = "plataforma", Ambiente = "base"}, {Ambiente = "dev"})
{
  "Ambiente" = "dev"
  "Equipe" = "plataforma"
}
```

`Ambiente` fica `"dev"` porque o segundo argumento fornece o último valor dessa chave. `Equipe` continua igual. Digite `exit` para sair. Só depois passe a expressão para o HCL e confira os efeitos no plan.

### Dez funções para explorar

Esta é uma seleção para aprender a procurar e testar, não uma lista para decorar.

| Função | Para que serve | Exemplo no console → resultado |
| --- | --- | --- |
| `lookup` | Lê uma chave no mapa, com alternativa se ela não existir. | `lookup({dev = "leste"}, "qa", "oeste")` → `"oeste"` |
| `try` | Tenta expressões em ordem, usando a primeira sem erro dinâmico. Não substitui validação. | `try({dev = "leste"}["qa"], "oeste")` → `"oeste"` |
| `coalesce` | Escolhe o primeiro argumento que não é nulo nem uma string vazia; não captura erros. | `coalesce(null, "", "dev")` → `"dev"` |
| `merge` | Junta mapas ou objetos. Em chaves repetidas, o último argumento prevalece. | `merge({Ambiente = "base"}, {Ambiente = "dev"})` → `Ambiente = "dev"` |
| `flatten` | Achata listas aninhadas diretamente em outra lista. | `flatten([["api"], ["web"]])` → `["api", "web"]` |
| `toset` | Converte em conjunto, sem posição garantida nem repetição. | `toset(["api", "api", "web"])` → conjunto com `api` e `web` |
| `length` | Conta elementos de uma coleção ou caracteres de um texto. | `length(["api", "web"])` → `2` |
| `join` | Junta textos com um separador. | `join("-", ["curso", "dev", "logs"])` → `"curso-dev-logs"` |
| `format` | Monta texto com valores em lugares definidos. | `format("%s-%02d", "curso", 3)` → `"curso-03"` |
| `jsonencode` | Converte um valor HCL em texto no formato JSON. | `jsonencode({ativo = true})` → texto `{"ativo":true}` |

Depois, [procure uma função fora da lista](https://developer.hashicorp.com/terraform/language/functions) para converter texto em minúsculas. Saber encontrá-la e validar o retorno é o objetivo.

## Pratique a ideia

[Abra o Lab 02.06](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que consultar a assinatura antes de usar uma função?
2. Que diferença existe entre lookup e try?
3. Qual saída prova o comportamento numa colisão de chaves?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/functions)
