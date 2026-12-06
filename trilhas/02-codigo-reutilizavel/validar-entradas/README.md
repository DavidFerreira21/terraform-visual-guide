# 02.03 · Validação de entradas

[← Aula anterior](../tipos-e-defaults/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.03](lab/README.md) · [Próxima aula →](../locals-e-outputs/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Qual valor pode atravessar o contrato?" width="72%">

## Qual valor pode atravessar o contrato?

Tipo e validade não são a mesma coisa. O tipo string aceita qualquer texto; a regra de negócio pode aceitar só um conjunto de ambientes. Uma verificação na variável aproxima a falha da entrada que precisa ser corrigida.

## Leia o desenho

- **Valor**: É uma string.
- **Regra**: Pertence à lista?.
- **Resultado**: Aceito ou mensagem acionável.

### Exemplo interpretado

`contains(["dev", "staging", "prod"], var.ambiente)` responde a uma pergunta objetiva. Uma entrada que não pertence à lista nunca chega à API da AWS nesse projeto.

Coloque essa condição em um bloco `validation` dentro de `variable`, junto com `error_message`. Se o texto digitado for `"prdo"`, ele continua sendo uma string, mas não está na lista. A mensagem pode dizer: “Use dev, staging ou prod”. Primeiro o tipo restringe a **forma**; depois a condição restringe os **valores** aceitáveis.

## O que observar na prática

A mensagem deve dizer como corrigir. Validação de entrada não serve para consultar permissões da AWS nem substituir política corporativa; serve aqui para descrever o que o módulo aceita como entrada.

## Pratique a ideia

[Abra o Lab 02.03](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que o tipo sozinho não pega prdo?
2. Onde ficaria a regra que consulta um recurso já existente na AWS?
3. Que informação torna uma mensagem de erro útil?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/values/variables)
