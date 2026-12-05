# Lab 03.07 · Blocos moved

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../importar/lab/README.md) · [Próxima →](../../substituicao/lab/README.md)

## Objetivo e hipótese

Renomeie o surrogate local de `lab` para `renamed`, preservando o ID. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+ em um diretório descartável, Bash/POSIX e nenhum acesso AWS. O fixture usa somente `terraform_data` como modelo de um recurso. **Custo AWS: nenhum.**

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Inicialize e revise/aplique um plano para `terraform_data.lab`. Anote o ID com `terraform state show terraform_data.lab`.
2. Em `main.tf`, renomeie o rótulo `lab` para `renamed`, sem mudar o input, e rode `terraform plan`. Não aplique.
3. Acrescente ao final:

```hcl
moved {
  from = terraform_data.lab
  to   = terraform_data.renamed
}
```

4. Rode `terraform plan -out=move.tfplan`. Confirme que o plan apresenta o movimento sem criação ou destruição, aplique esse plano e compare `terraform state show terraform_data.renamed` com o ID anterior.

## Resultado esperado

Antes do moved, há criação e remoção propostas. Com o moved, o mesmo ID migra ao novo endereço sem recriação.

## Diagnóstico e reflexão

- O rótulo do destino é exatamente o da declaração atual?
- O endereço inclui a chave ou o módulo quando a instância depende disso?
- Você introduziu uma mudança de atributo que também exige substituição?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Execute um plano de destruição apenas para o surrogate local. Apague os arquivos temporários depois.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/modules/develop/refactoring)
