# Lab 03.14 · Uso excepcional de target

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../recuperar-state/lab/README.md) · [Próxima →](../../outputs-entre-stacks/lab/README.md)

## Objetivo e hipótese

Planeje um recurso com uma dependência, mais um recurso independente fora do recorte. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+ em um diretório descartável, Bash/POSIX e nenhum acesso AWS. O fixture usa somente `terraform_data` como modelo de um recurso. **Custo AWS: nenhum.**

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Rode `terraform init` e `terraform plan -out=full.tfplan`. Liste os três objetos propostos.
2. Rode `terraform plan -target=terraform_data.app -out=focused.tfplan`. Liste os endereços exibidos e compare com o resultado completo.
3. Explique por que `terraform_data.base` aparece apesar do target, e por que `terraform_data.independent` não aparece.
4. Rode `terraform plan` novamente sem target e encerre. Não precisa criar nada.

## Resultado esperado

A visão completa mostra três criações. O plan focalizado inclui app e base, mas não independent.

## Diagnóstico e reflexão

- O endereço de target existe exatamente como escrito?
- App faz referência real à saída de base?
- O último plan foi feito sem a flag?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Nenhum apply; apague os planos e o diretório temporário do lab.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/cli/commands/plan)
