# 04.07 · Recortar o plan com -exclude

[← Aula anterior](../recursos-opcionais/README.md) · [↑ Camada 04](../README.md) · [🧪 Lab 04.07](lab/README.md)

<img src="assets/infografico.webp" alt="O que mais fica de fora? Volte ao plan completo antes de concluir." width="85%">

**Objetivo:** Entenda por que excluir uma dependência também tira do plano quem precisa dela.

## Um recorte pelo que fica de fora

Na [aula de target](../../03-operacao-segura/target/README.md), `-target` inclui o alvo e as **dependências dele**. Desde o [OpenTofu 1.9](https://opentofu.org/blog/opentofu-1-9-0/), `-exclude` permite o recorte contrário: ignora o endereço indicado e os objetos que **dependem dele**. Os dois recortes não são combinados no mesmo comando.

Pense em três recursos. `app` precisa do ID de `base`. `auditoria` é independente. Num ambiente vazio, o plan completo mostra os três. Com `tofu plan -exclude=terraform_data.base`, tanto `base` quanto `app` ficam fora, e só `auditoria` aparece na proposta.

## Onde os motores diferem

No par testado, Terraform 1.17.2 aceita `-target`, mas não tem `-exclude` no `plan`. A diferença é de **opção do comando**, não do modelo de dependências. O OpenTofu também aceita `-exclude-file` para listar endereços num arquivo. O exemplo usa só uma exclusão para mostrar o efeito com clareza.

## Recortar não é resolver

Use apenas para uma situação excepcional, não como mecanismo para esconder mudanças que ainda precisam ser decididas. Isto não remove o objeto do state nem equivale a `removed`. Antes de concluir, volte ao plan completo para descobrir o que ficou pendente.

## Pratique a ideia

[Abra o Lab 04.07](lab/README.md) para comparar os dois motores com Terraform **1.17.2** e OpenTofu **1.13.11**.

## Referências oficiais

- [OpenTofu: plan e recortes](https://opentofu.org/docs/v1.13/cli/commands/plan/)
- [Terraform: terraform plan](https://developer.hashicorp.com/terraform/cli/commands/plan)
