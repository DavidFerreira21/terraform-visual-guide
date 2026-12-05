# Lab 03.08 · Substituição

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../moved/lab/README.md) · [Próxima →](../../prevent-destroy/lab/README.md)

## Objetivo e hipótese

Force uma substituição local no plan e compare as duas ordens sem aplicar nenhuma. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+ em um diretório descartável, Bash/POSIX e nenhum acesso AWS. O fixture usa somente `terraform_data` como modelo de um recurso. **Custo AWS: nenhum.**

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Inicialize, revise um plan para `terraform_data.lab` e aplique o baseline.
2. Rode `terraform plan -replace=terraform_data.lab`. Registre a ordem exibida e descarte esse plan.
3. Dentro do recurso, acrescente:

```hcl
lifecycle {
  create_before_destroy = true
}
```

4. Rode novamente `terraform plan -replace=terraform_data.lab` e compare. Explique por que um bucket S3 com o mesmo nome não poderia coexistir com sua substituição, ainda que o surrogate local possa.

## Resultado esperado

A primeira execução indica destruir antes de criar; a segunda, criar antes de destruir. Nada foi substituído de fato.

## Diagnóstico e reflexão

- O endereço passado a -replace está no state do diretório?
- O lifecycle está no bloco resource correto?
- Você está lendo o símbolo da operação ou só o resumo final?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise e destrua apenas o `terraform_data` local. Não aplique planos de substituição guardados.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
