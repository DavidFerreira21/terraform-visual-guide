# 02.10 · O que merece virar módulo?

[← Aula anterior](../consumir-modulo/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.10](lab/README.md) · [Próxima aula →](../criar-modulo/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Onde a responsabilidade do módulo começa e termina?" width="85%">

## Onde a responsabilidade do módulo começa e termina?

Um recurso direto na raiz é ótimo quando não há uma decisão de design recorrente. Um módulo vale quando encapsula uma responsabilidade com um contrato claro, como criar um bucket com um padrão de acesso. Uma caixa genérica com uma flag para cada decisão transfere o projeto inteiro ao consumidor.

## Leia o desenho

- **Raiz direta**: Pouca repetição.
- **Módulo coeso**: Responsabilidade e padrões.
- **Caixa genérica**: Flags demais, contrato frágil.

### Exemplo interpretado

Para o bucket de logs, prefixo e tags descrevem a necessidade de cada aplicativo. Já bloquear acesso público define como esse módulo entrega um bucket, então a proteção fica no filho e não aparece como flag.

## O que observar na prática

A regra do laboratório é que bloquear acesso público faz parte do contrato. Não ofereça um interruptor para afastá-la por conveniência. Também não trate isso como substituto para controles de conta ou organização: a plataforma precisa dos dois níveis.

## Pratique a ideia

[Abra o Lab 02.10](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Que duplicação justifica um módulo?
2. Por que uma política deve ser regra interna, não flag?
3. Quando é certo não criar módulo nenhum?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
