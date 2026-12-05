# Lab 03.03 · Proteção do state

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../locking/lab/README.md) · [Próxima →](../../detectar-drift/lab/README.md)

## Objetivo e hipótese

Provar a diferença com texto fictício e sem provider externo. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+ em um diretório descartável, Bash/POSIX e nenhum acesso AWS. O fixture usa somente `terraform_data` como modelo de um recurso. **Custo AWS: nenhum.**

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Use apenas o valor padrão fictício do fixture. Rode `terraform init` e `terraform plan -out=sensitive.tfplan`.
2. Execute `terraform show sensitive.tfplan`: procure a indicação de dado sensível. Verifique que o plano só manipula `terraform_data`, depois rode `terraform apply sensitive.tfplan`.
3. Compare `terraform output` com `grep -q 'EXEMPLO-FICTICIO-DA-TRILHA' terraform.tfstate && echo "o valor existe no state"`. A segunda linha revela somente a presença da sentinela, não imprime o arquivo.
4. Identifique dois locais que você protegeria se esse exercício usasse S3: o objeto de state e os artefatos de CI.

## Resultado esperado

Saída normal com valor oculto; o teste local confirma que esse valor ainda existe no snapshot.

## Diagnóstico e reflexão

- O valor foi marcado como sensitive no output também?
- Você está olhando o state atual ou um plano anterior?
- O lab comprovou proteção ou somente a ocultação na saída?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise e execute `terraform destroy`, depois remova plano, state, backups e a pasta temporária apenas deste lab. Nunca comite os arquivos gerados.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/manage-sensitive-data)
