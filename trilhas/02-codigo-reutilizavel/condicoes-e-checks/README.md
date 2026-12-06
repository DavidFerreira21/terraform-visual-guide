# 02.16 · Condições e checks

[← Aula anterior](../separar-ambientes/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.16](lab/README.md) · [Próxima aula →](../terraform-test/README.md)

<img src="assets/infografico.webp" alt="Infográfico: O que bloqueia e o que apenas alerta?" width="72%">

## O que bloqueia e o que apenas alerta?

Uma precondition exige que uma premissa seja verdadeira antes de usar o recurso ou dado. Uma postcondition verifica uma garantia sobre o resultado. Um check testa uma afirmação da configuração e, quando falha durante operações normais, emite um aviso sem travar a execução.

## Leia o desenho

- **Precondition**: Premissa antes da operação.
- **Postcondition**: Garantia sobre o resultado.
- **Check**: Observação que pode alertar.

### Exemplo interpretado

Por exemplo, se um ambiente for inválido, uma precondition pode bloquear antes de operar. Uma regra de inventário pouco crítica, como recomendar uma tag, pode virar check e sinalizar desvio sem interromper o trabalho.

## O que observar na prática

As checagens são avaliadas quando a informação está disponível. Não use check como substituto para um bloqueio obrigatório. Uma postcondition verificada após uma operação não desfaz automaticamente o que já aconteceu.

## Pratique a ideia

[Abra o Lab 02.16](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que a postcondition não é rollback?
2. Quando um check é a ferramenta errada?
3. Por que o plan só avalia certas condições quando os valores ficam conhecidos?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/custom-conditions)
