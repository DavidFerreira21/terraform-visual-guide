# Lab 03.12 · Falha parcial

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../removed/lab/README.md) · [Próxima →](../../recuperar-state/lab/README.md)

## Objetivo e hipótese

Faça uma segunda ação falhar de propósito, depois conclua sem repetir a primeira ação. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+ em um diretório descartável, Bash/POSIX e nenhum acesso AWS. O fixture usa somente `terraform_data` como modelo de um recurso. **Custo AWS: nenhum.**

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Em Bash/POSIX, inicialize e rode `terraform plan -out=fault.tfplan`. O plan contém só dois recursos locais. Aplique e espere o erro controlado.
2. Execute `terraform state list` e `terraform state show terraform_data.first`. Anote se a primeira ação sobreviveu e o que o Terraform registrou da segunda.
3. Em `main.tf`, altere o comando do provisioner de `exit 1` para `exit 0`. Descarte o plano antigo.
4. Rode `terraform plan -out=recovery.tfplan`, confira que o primeiro objeto não precisa ser recriado e aplique somente o plano novo.

## Resultado esperado

A primeira ação está no state mesmo depois do erro. O plano novo trata a segunda ação sem recriar a primeira.

## Diagnóstico e reflexão

- O erro apareceu no provisioner ou antes do apply?
- A dependência via input obrigou a primeira ação a concluir antes?
- O plan de recuperação propõe só o que falta ou também muda algo já bem-sucedido?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise e destrua apenas os dois objetos locais criados. Remova os planos e backups do exercício.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/cli/commands/apply)
