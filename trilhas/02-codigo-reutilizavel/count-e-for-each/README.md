# 02.07 · count ou for_each?

[← Aula anterior](../funcoes/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.07](lab/README.md) · [Próxima aula →](../blocos-dynamic/README.md)

<img src="assets/infografico.webp" alt="Infográfico: O endereço usa posição ou identidade?" width="85%">

## O endereço usa posição ou identidade?

`count` identifica instâncias por índice; `for_each` usa a chave do mapa ou cada string do conjunto. Se a identidade real é estável e tem nome, a chave costuma comunicar melhor a intenção e evita que excluir um item intermediário desloque os demais.

Uma **instância** é uma ocorrência concreta de um bloco. Para três serviços, `count = 3` pede três instâncias; `count.index` informa a posição de cada uma, começando em zero. `for_each` recebe um mapa ou conjunto de strings; `each.key` informa a chave e, com mapa, `each.value` lê o valor associado. Isso amplia o exemplo de [valores ainda desconhecidos no plan](../../01-fundamentos/known-after-apply/README.md): o plano precisa saber quais chaves dão nome às instâncias.

## Leia o desenho

- **Coleção**: api, jobs, web.
- **count**: [0], [1], [2].
- **for_each**: Chaves api, jobs, web.

### Exemplo interpretado

`terraform_data.por_indice[1]` representa a segunda posição. `terraform_data.por_chave["jobs"]` representa jobs. Quando a posição muda, a primeira referência pode passar a identificar outra coisa.

## O que observar na prática

Nenhum deles blinda uma refatoração automaticamente. Trocar `count` por `for_each` altera os endereços, e renomear a chave também muda a identidade no state. O lab usa terraform_data local para tornar os efeitos reversíveis.

## Pratique a ideia

[Abra o Lab 02.07](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Que identificação fica no state em cada modelo?
2. Quando count é suficiente?
3. Por que alterar a chave pode exigir moved?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/meta-arguments/for_each)
