# 🧪 Lab 01.08 · Como ler um plan

[← Lab 01.07](../../primeiro-ciclo/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.09 →](../../known-after-apply/lab/README.md)

## Objetivo e hipótese

Aprenda a reconhecer criação, atualização, substituição e remoção sem usar recursos faturáveis. `terraform_data` simula as ações que você também lê em um plan AWS.

**Ambiente:** Terraform, sem conta AWS; copie esta pasta para ficar com state independente.

## Experimento

1. Rode `terraform init` e `terraform plan`. Confira uma criação local e então use `terraform apply` para montar a linha de base.
2. Em [main.tf](main.tf), troque apenas o valor de `input` e rode novo plan; observe o `~`. Não aplique.
3. Reponha `input` e altere `triggers_replace`. Rode novo plan e localize o cabeçalho `must be replaced` e a mudança em `triggers_replace`. Não aplique.
4. Rode `terraform plan -destroy` e observe o `-` de remoção. Compare o resumo com o da etapa anterior.

## Evidência e diagnóstico

- [ ] Em cada captura do plan, aponte o endereço, o símbolo e a razão da ação.
- [ ] O resumo da substituição conta uma adição e uma destruição para o mesmo endereço.
- Se `input` acionou substituição, você mudou `triggers_replace` ao mesmo tempo?
- Se o plan só mostra criação, você montou a linha de base no mesmo diretório?
- O que um plano de remoção ensina que não dá para inferir só pelo número de recursos?

## Limpeza

Restaure os valores de exemplo. Revise a remoção de `terraform_data.exemplo` antes de rodar `terraform destroy` nesta cópia.

## 🔗 Referência

- [Terraform: comando plan](https://developer.hashicorp.com/terraform/cli/commands/plan)
