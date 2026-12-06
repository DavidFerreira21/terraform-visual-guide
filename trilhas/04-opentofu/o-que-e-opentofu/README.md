# 04.01 · O que é OpenTofu?

[↑ Camada 04](../README.md) · [🧪 Lab 04.01](lab/README.md) · [Próxima: migração →](../migracao-segura/README.md)

<img src="assets/infografico.webp" alt="Origem comum e caminhos distintos de Terraform e OpenTofu" width="85%">

**Objetivo:** reconhecer o que se reaproveita ao trocar o executor e o que precisa ser validado novamente.

## Uma origem comum, dois projetos

Em 2023, a HashiCorp anunciou que novas versões do Terraform passariam da MPL 2.0 para a Business Source License. O OpenTofu nasceu como um fork do código ainda licenciado sob MPL 2.0, com governança comunitária sob a Linux Foundation. Um fork parte de uma base de código existente, mas passa a ter manutenção, decisões e lançamentos próprios. O CLI do OpenTofu se chama `tofu`.

O modelo mental das três camadas anteriores continua útil: declaramos infraestrutura em HCL, o motor resolve o grafo, os providers falam com as APIs e o state guarda o vínculo entre endereços e recursos. Embora `tofu plan` seja familiar pra quem usa `terraform plan`, o nome parecido não substitui uma verificação.

Se você chegou direto aqui, faça antes pelo menos o [primeiro ciclo de Terraform](../../01-fundamentos/primeiro-ciclo/README.md) e a [aula de state](../../01-fundamentos/codigo-state-real/README.md). Ao chamar OpenTofu de outro **executor**, queremos dizer outro programa que interpreta o HCL e executa as etapas, não um novo formato de infraestrutura.

## Onde termina a semelhança

| O que olhar | Pergunta pra responder |
| --- | --- |
| **Código e CLI** | Os argumentos, blocos, funções e opções da CLI existem nas duas versões? |
| **Dependências** | Os módulos estão disponíveis na origem indicada? O mesmo provider e versão resolvem no registry utilizado? O lockfile continua coerente? |
| **Backend e state** | O motor lê aquela versão do state e seus metadados, obtém o lock e tem autorização no backend? |
| **Plan salvo** | Foi gerado pelo mesmo motor e versão que vão aplicá-lo? Gere novos planos ao trocar de motor. |

Por exemplo, uma configuração de S3 feita apenas com atributos suportados pela versão escolhida do provider AWS pode sair intacta da migração. Ainda assim, teste com as versões exatas do CLI e do provider e revise o plan. Já ativar a criptografia nativa de state no OpenTofu muda o que outro executor consegue ler. O lab retira essas variáveis de propósito: usa só o recurso embutido `terraform_data` e dois states locais independentes.

## Revise

1. Quais três partes, além do HCL, você checaria antes de trocar o executor?
2. Por que a ausência de plugins externos no lab é útil? O que deixa de ser comprovado?
3. Você reutilizaria um plan binário do Terraform no OpenTofu? Por quê?

## Referências oficiais

- [Anúncio do fork pelo OpenTofu](https://opentofu.org/fork/)
- [FAQ do OpenTofu: origem e governança](https://opentofu.org/faq/)
- [Guia de migração do OpenTofu](https://opentofu.org/docs/intro/migration/)
