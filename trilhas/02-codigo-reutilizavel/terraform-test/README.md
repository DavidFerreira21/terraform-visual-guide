# 02.17 · Testar o contrato do módulo

[← Aula anterior](../condicoes-e-checks/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.17](lab/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como provar comportamento sem publicar infraestrutura?" width="72%">

## Como provar comportamento sem publicar infraestrutura?

Um arquivo `.tftest.hcl` descreve casos, entradas e expectativas. Em um teste de contrato, você não precisa reproduzir a implementação: verifique o que o consumidor espera, como um output calculado e a rejeição de entrada inválida.

Uma **asserção** é uma expectativa que o teste verifica, por exemplo “o nome entregue deve começar com app”. `terraform test` executa os casos do arquivo. Um **mock** é um substituto controlado para o provider real: ele permite testar a lógica da configuração com respostas simuladas, sem concluir que a AWS aceitaria as mesmas operações.

## Leia o desenho

- **Entrada**: Um caso válido ou inválido.
- **Plan de teste**: Sem recursos AWS.
- **Asserção**: Contrato confirmado ou falha.

### Exemplo interpretado

`expect_failures = [var.prefixo]` não quer dizer “qualquer erro vale”. O teste pretende observar falha na validação daquela entrada, enquanto o caso positivo confirma o nome como parte do contrato.

## O que observar na prática

Um teste com command = plan só prova o que dá para observar antes do apply. Mocks testam lógica isolada, não disponibilidade de um serviço, configuração IAM, nem comportamento real do provider. Testes cujo comportamento exija apply precisam de isolamento e limpeza próprios.

## Pratique a ideia

[Abra o Lab 02.17](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Que parte do contrato é observável em um plan?
2. Por que testar a entrada inválida mesmo com uma validação declarada?
3. O que um mock de provider não pode provar?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/tests)
