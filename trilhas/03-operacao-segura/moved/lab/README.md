# Lab 03.07 · Blocos moved

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../importar/lab/README.md) · [Próxima →](../../substituicao/lab/README.md)

## O que você vai comprovar

Renomear um recurso no código muda o endereço pelo qual o Terraform o conhece. Você vai comparar duas propostas: uma que remove e recria o recurso e outra que apenas muda seu endereço, preservando o mesmo ID.

**Pré-requisitos e custo:** Terraform 1.11+ e uma cópia descartável de `trilhas/03-operacao-segura/moved/lab`, onde fica o [main.tf](main.tf). O recurso embutido `terraform_data` representa o objeto do exercício sem criar nada na AWS.

## 1 · Crie o recurso e anote o ID

```bash
terraform init
terraform plan
```

Espere uma única criação de `terraform_data.lab`. Rode `terraform apply`, revise a proposta novamente e confirme apenas se ela continuar igual. Depois:

```bash
terraform state show terraform_data.lab
```

Anote o valor de `id`. O endereço tem o tipo e o rótulo do bloco; o ID identifica o objeto registrado no state.

## 2 · Renomeie e veja o que daria errado

Em `main.tf`, troque apenas o rótulo `"lab"` por `"renamed"`. Mantenha o `input` e rode:

```bash
terraform plan
```

Espere o plano propor remover `terraform_data.lab` e criar `terraform_data.renamed`. **Não aplique esse plano.**

## 3 · Declare o endereço antigo e o novo

Acrescente ao final de `main.tf`:

```hcl
moved {
  from = terraform_data.lab
  to   = terraform_data.renamed
}
```

```bash
terraform plan -out=move.tfplan
terraform show move.tfplan
```

Prossiga só se aparecer o movimento de `terraform_data.lab` para `terraform_data.renamed` com **0 a adicionar, 0 a alterar e 0 a destruir**. Então aplique a proposta já revisada e consulte o novo endereço:

```bash
terraform apply move.tfplan
terraform state show terraform_data.renamed
```

O comando de apply do plano salvo não pede uma nova confirmação. Compare o ID mostrado com o primeiro: ele deve ser o mesmo. Se o plano ainda propor criação ou destruição, pare e confira os dois endereços do bloco `moved`.

## Diagnóstico e reflexão

- O rótulo do destino é exatamente o da declaração atual?
- O endereço inclui a chave ou o módulo quando a instância depende disso?
- Você introduziu uma mudança de atributo que também exige substituição?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Rode `terraform plan -destroy`. Se a única remoção for `terraform_data.renamed`, rode `terraform destroy` e confirme só se a proposta for a mesma. Depois descarte a cópia do lab.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/modules/develop/refactoring)
