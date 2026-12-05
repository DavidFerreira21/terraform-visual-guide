# 🧪 Lab 01.01 · O que é infraestrutura como código?

[↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.02 →](../../anatomia-projeto/lab/README.md)

## Objetivo e hipótese

Observe por que a mesma declaração não solicita uma segunda criação depois do primeiro apply. O exemplo local simula uma intenção de configuração de tags de AWS, sem chamar a AWS.

**Ambiente:** Terraform e terminal; não requer conta AWS e não cria recursos faturáveis. Use uma cópia desta pasta, sem state existente.

## Experimento

1. Leia [main.tf](main.tf). Troque o valor de `Environment` por `sandbox`. Antes de rodar, anote: o plan deve criar, editar ou destruir?
2. Rode `terraform init` e `terraform plan`. Confira que só `terraform_data.intencao` será adicionado.
3. Rode `terraform apply` e confirme apenas o recurso descrito acima. Rode `terraform plan` de novo sem editar nada.
4. Edite apenas `Owner`, rode outro plan e **não aplique**. Compare essa proposta com a inicial.

## Evidência e diagnóstico

- [ ] Guarde a ação proposta em cada uma das três leituras: primeiro plan, plan sem mudanças e plan após a edição.
- [ ] Explique por que o último plan muda o resultado mesmo que nenhum comando tenha sido alterado.
- O que aconteceria se você ajustasse a palavra no código mas não rodasse Terraform de novo?
- Se o primeiro plan não propôs criação, havia algum state nessa pasta?
- Por que uma tag pendente de apply não é evidência de alteração já feita?

## Limpeza

Restaure a edição se quiser. Na pasta desta cópia, rode `terraform plan -destroy`, confira o único endereço de teste e rode `terraform destroy`.

## 🔗 Referência

- [Terraform: introdução](https://developer.hashicorp.com/terraform/intro)
