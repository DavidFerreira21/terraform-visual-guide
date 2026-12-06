# 02.04 · Locals e outputs

[← Aula anterior](../validar-entradas/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.04](lab/README.md) · [Próxima aula →](../expressoes/README.md)

<img src="assets/infografico.webp" alt="Infográfico: O valor fica dentro ou sai do módulo?" width="72%">

## O valor fica dentro ou sai do módulo?

Um local dá nome a uma expressão interna, como o nome comum de recursos. O módulo pode recalculá-lo sempre que as entradas mudarem. Um output define parte da interface do módulo, como um identificador que o consumidor pode encadear em outra etapa.

Pense no fluxo em uma pasta antes de pensar em módulos filhos: `var.projeto` e `var.ambiente` entram; um bloco `locals` dá um nome interno ao texto calculado; um bloco `output` informa o que mostrar como resultado dessa configuração. Um **contrato** é o que o código promete aceitar e entregar. Vamos usar a mesma ideia em [módulos filhos](../consumir-modulo/README.md) mais adiante.

## Leia o desenho

- **Inputs**: Projeto e ambiente.
- **Locals**: Nome calculado internamente.
- **Output**: Contrato para o consumidor.

### Exemplo interpretado

A expressão `local.nome_bucket` refere-se ao valor interno. `module.logs.bucket_id` lê uma saída do módulo chamado logs. São dois momentos da interface, ainda que os valores tenham a mesma forma.

## O que observar na prática

Um local não pode ser passado pela CLI como variável nem lido por um módulo pai. Um output de um módulo filho só vira output da raiz se a raiz o expuser. Marcar um output como sensitive não retira o valor do state.

## Pratique a ideia

[Abra o Lab 02.04](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Qual das duas declarações é parte do contrato?
2. De onde vêm os valores usados em locals?
3. Como um pai lê o output de um filho?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/values/outputs)
