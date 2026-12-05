# Lab 03.09 · Prevent destroy

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../substituicao/lab/README.md) · [Próxima →](../../ignore-changes/lab/README.md)

## Objetivo e hipótese

Veja a proteção parar o plano e depois demonstre, sem aplicar, a lacuna quando a declaração some. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+ em um diretório descartável, Bash/POSIX e nenhum acesso AWS. O fixture usa somente `terraform_data` como modelo de um recurso. **Custo AWS: nenhum.**

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Inicialize, revise e aplique só o plan de criação do `terraform_data`.
2. Rode `terraform plan -destroy`. Observe o erro. Antes do próximo passo, guarde uma cópia local de `main.tf`.
3. Remova apenas o bloco `resource` e rode um plan normal. Confira que ele passa a propor remoção; **não aplique**.
4. Restaure o bloco original antes de avaliar a limpeza.

## Resultado esperado

Com lifecycle presente o plan de destruição falha. Com a declaração removida, um plan normal pode propor a remoção.

## Diagnóstico e reflexão

- A criação chegou a ser aplicada antes do experimento?
- A remoção foi proposta com o bloco declarado ou depois de apagá-lo?
- A operação foi executada neste diretório de lab, não em outro state?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Após restaurar a declaração, retire somente o lifecycle do surrogate e revise o plano de limpeza, que deve remover somente esse objeto local.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
