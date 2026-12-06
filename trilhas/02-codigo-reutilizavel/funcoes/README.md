# 02.06 · Funções: achar, escolher e testar

[← Aula anterior](../expressoes/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.06](lab/README.md) · [Próxima aula →](../count-e-for-each/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como descobrir a função certa sem decorar?" width="85%">

## Como descobrir a função certa sem decorar?

A linguagem já oferece funções para coleções, texto, JSON e outras transformações. Comece por identificar o tipo de entrada e de saída, abra o catálogo oficial, escolha uma categoria, leia a assinatura, copie um exemplo simples para o console e só depois adapte ao projeto.

## Leia o desenho

- **Problema**: Nome e tags AWS.
- **Catálogo**: Ache a categoria.
- **Console**: Teste entradas e retorno.
- **Plan**: Confirme o uso no HCL.

### Exemplo interpretado

Se a pergunta é “como sobrepor as tags deste ambiente?”, procure Coleções antes de procurar Texto. `merge(base, ambiente)` devolve um mapa; para confirmar precedência, use a mesma chave nas duas entradas e veja o resultado.

## O que observar na prática

As dez abaixo são uma seleção didática, não um ranking. `try` trata erros dinâmicos de avaliação: não é um substituto para validação. `coalesce` trata nulidade ou texto vazio, não erros. `toset` perde ordenação e deduplica. JSON gerado é apropriado para integrações, mas atenção: isso não o torna secreto.

### Dez funções para explorar

| Categoria | Função | Experimento curto no console |
| --- | --- | --- |
| Consulta | `lookup` | `lookup({dev = "us-east-1"}, "qa", "us-west-2")` |
| Entradas | `try` | `try({dev = "us-east-1"}["qa"], "us-west-2")` |
| Entradas | `coalesce` | `coalesce(null, "", "dev")` |
| Coleções | `merge` | `merge({Ambiente = "base"}, {Ambiente = "dev"})` |
| Coleções | `flatten` | `flatten([["api"], ["jobs", "web"]])` |
| Coleções | `toset` | `toset(["api", "api", "web"])` |
| Coleções | `length` | `length(["api", "web"])` |
| Texto | `join` | `join("-", ["curso", "dev", "logs"])` |
| Texto | `format` | `format("%s-%02d", "curso", 3)` |
| Serialização | `jsonencode` | `jsonencode({ambiente = "dev", ativo = true})` |

## Pratique a ideia

[Abra o Lab 02.06](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que consultar a assinatura antes de usar uma função?
2. Que diferença existe entre lookup e try?
3. Qual saída prova o comportamento numa colisão de chaves?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/functions)
