# 🧪 Lab 01.10 · O que o Terraform só sabe depois do apply?

[← Lab 01.09](../../ler-plan/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.11 →](../../codigo-state-real/lab/README.md)

## Objetivo e hipótese

Prove localmente que um ID desconhecido pode ser valor de uma instância, mas não pode definir as chaves dela durante o plan inicial.

**Ambiente:** cópia nova desta pasta, Terraform sem AWS e sem custo. State vazio é necessário para reproduzir um ID ainda desconhecido. Não aplique até o passo 4.

## Experimento

1. Rode `terraform init` e `terraform plan`. Dentro de `terraform_data.consumidor["primario"]`, compare o ID desconhecido, o literal `"sandbox"` e a observação `null`.
2. Em [main.tf](main.tf), troque o argumento `for_each` por `toset([terraform_data.origem.id])`. Rode `terraform plan` e leia o diagnóstico sobre o conjunto ser desconhecido.
3. Restaure o mapa com uma chave fixa. Rode novo plan e procure o endereço estável; o ID ainda pode estar desconhecido.
4. Rode `terraform apply` apenas para os dois recursos locais. Rode `terraform output -raw id_gerado` e compare com o valor que estava desconhecido.

## Evidência e diagnóstico

- [ ] Salve a evidência do plan válido, do erro com chaves desconhecidas e do ID real depois do apply.
- Se a contraprova não falhar porque o ID já existe, rode em uma cópia nova sem state.
- Se você vê `null`, isso mostra um atraso da API ou uma entrada deliberadamente ausente?
- Como o desenho mudaria para duas instâncias de consumidores sem usar IDs como chaves?

## Limpeza

Rode `terraform plan -destroy`, confirme só os dois recursos locais do lab e rode `terraform destroy`.

## 🔗 Referência

- [Terraform: limitações de for_each](https://developer.hashicorp.com/terraform/language/meta-arguments/for_each)
