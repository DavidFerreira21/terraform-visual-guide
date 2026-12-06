# 02.11 · Criar um módulo

[← Aula anterior](../contrato-do-modulo/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.11](lab/README.md) · [Próxima aula →](../compor-modulos/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como transformar uma configuração numa unidade reutilizável?" width="72%">

## Como transformar uma configuração numa unidade reutilizável?

Extraia para o filho somente o que pertence à mesma responsabilidade. A raiz descreve o cenário e as decisões do ambiente. O filho normalmente declara entradas, recursos, saídas e requisitos de provider; os arquivos variables.tf e outputs.tf ajudam a navegação, mas não impõem ordem.

Uma responsabilidade é o que o módulo entrega de ponta a ponta, neste caso um bucket de um tipo bem definido. Comece com três decisões: **quais entradas** o consumidor precisa escolher, **o que fica fixo** no módulo e **quais saídas** o consumidor usa. É a transformação do [contrato da aula anterior](../contrato-do-modulo/README.md) em arquivos de verdade.

## Leia o desenho

- **Raiz atual**: Configuração direta.
- **Novo filho**: Recursos e contrato.
- **Raiz fina**: Passa valores e lê saída.

### Exemplo interpretado

No desenho, o prefixo que antes estava fixo no resource vira `var.prefixo`. O identificador do bucket aparece como output. A raiz recupera o comportamento original passando os mesmos valores que já usava.

## O que observar na prática

Extrair infraestrutura já aplicada muda endereços. Este lab trabalha apenas com código ainda não aplicado. Em infraestrutura existente, a camada 3 mostra como revisar o state e usar `moved` para preservar a identidade.

## Pratique a ideia

[Abra o Lab 02.11](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Quais valores pertencem à raiz?
2. Por que o requisito de provider também é declarado no filho?
3. Se o primeiro plan tivesse sido aplicado, qual diferença exigiria cuidado?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/structure)
