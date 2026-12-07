# Catálogo de aulas e infográficos

[⌂ Início](../README.md) · [Guia dos labs](labs.md)

## 01 · Fundamentos

Do primeiro arquivo HCL à primeira mudança na AWS.

| Aula | Conceito | Aprender | Praticar |
| :-- | :-- | :-- | :-- |
| 01.01 | O que é infraestrutura como código? | [📖 Aula](../trilhas/01-fundamentos/infraestrutura-como-codigo/README.md) | [🧪 Lab 01.01](../trilhas/01-fundamentos/infraestrutura-como-codigo/lab/README.md) |
| 01.02 | Anatomia de um projeto Terraform | [📖 Aula](../trilhas/01-fundamentos/anatomia-projeto/README.md) | [🧪 Lab 01.02](../trilhas/01-fundamentos/anatomia-projeto/lab/README.md) |
| 01.03 | Como ler HCL: blocos, argumentos e expressões | [📖 Aula](../trilhas/01-fundamentos/ler-hcl/README.md) | [🧪 Lab 01.03](../trilhas/01-fundamentos/ler-hcl/lab/README.md) |
| 01.04 | Providers e autenticação AWS | [📖 Aula](../trilhas/01-fundamentos/providers/README.md) | [🧪 Lab 01.04](../trilhas/01-fundamentos/providers/lab/README.md) |
| 01.05 | AWS Emulator: Terraform sem uma conta AWS | [📖 Aula](../trilhas/01-fundamentos/aws-emulator/README.md) | [🧪 Lab 01.05](../trilhas/01-fundamentos/aws-emulator/lab/README.md) |
| 01.06 | Resources vs. data sources | [📖 Aula](../trilhas/01-fundamentos/resources-data-sources/README.md) | [🧪 Lab 01.06](../trilhas/01-fundamentos/resources-data-sources/lab/README.md) |
| 01.07 | Referências entre recursos e grafo | [📖 Aula](../trilhas/01-fundamentos/referencias-grafo/README.md) | [🧪 Lab 01.07](../trilhas/01-fundamentos/referencias-grafo/lab/README.md) |
| 01.08 | Primeiro ciclo: init, fmt, validate, plan e apply | [📖 Aula](../trilhas/01-fundamentos/primeiro-ciclo/README.md) | [🧪 Lab 01.08](../trilhas/01-fundamentos/primeiro-ciclo/lab/README.md) |
| 01.09 | Como ler um plan | [📖 Aula](../trilhas/01-fundamentos/ler-plan/README.md) | [🧪 Lab 01.09](../trilhas/01-fundamentos/ler-plan/lab/README.md) |
| 01.10 | O que o Terraform só sabe depois do apply? | [📖 Aula](../trilhas/01-fundamentos/known-after-apply/README.md) | [🧪 Lab 01.10](../trilhas/01-fundamentos/known-after-apply/lab/README.md) |
| 01.11 | Código, state e infraestrutura real | [📖 Aula](../trilhas/01-fundamentos/codigo-state-real/README.md) | [🧪 Lab 01.11](../trilhas/01-fundamentos/codigo-state-real/lab/README.md) |
| 01.12 | Como funciona a destruição | [📖 Aula](../trilhas/01-fundamentos/destruicao-segura/README.md) | [🧪 Lab 01.12](../trilhas/01-fundamentos/destruicao-segura/lab/README.md) |

## 02 · Código reutilizável

Expressões, inputs e módulos com contratos que fazem sentido.

| Aula | Conceito | Aprender | Praticar |
| :-- | :-- | :-- | :-- |
| 02.01 | Fontes e precedência de variáveis | [📖 Aula](../trilhas/02-codigo-reutilizavel/precedencia-variaveis/README.md) | [🧪 Lab 02.01](../trilhas/02-codigo-reutilizavel/precedencia-variaveis/lab/README.md) |
| 02.02 | Tipos e valores padrão | [📖 Aula](../trilhas/02-codigo-reutilizavel/tipos-e-defaults/README.md) | [🧪 Lab 02.02](../trilhas/02-codigo-reutilizavel/tipos-e-defaults/lab/README.md) |
| 02.03 | Validação de entradas | [📖 Aula](../trilhas/02-codigo-reutilizavel/validar-entradas/README.md) | [🧪 Lab 02.03](../trilhas/02-codigo-reutilizavel/validar-entradas/lab/README.md) |
| 02.04 | Locals e outputs | [📖 Aula](../trilhas/02-codigo-reutilizavel/locals-e-outputs/README.md) | [🧪 Lab 02.04](../trilhas/02-codigo-reutilizavel/locals-e-outputs/lab/README.md) |
| 02.05 | Transformar dados com expressões | [📖 Aula](../trilhas/02-codigo-reutilizavel/expressoes/README.md) | [🧪 Lab 02.05](../trilhas/02-codigo-reutilizavel/expressoes/lab/README.md) |
| 02.06 | Funções: achar, escolher e testar | [📖 Aula](../trilhas/02-codigo-reutilizavel/funcoes/README.md) | [🧪 Lab 02.06](../trilhas/02-codigo-reutilizavel/funcoes/lab/README.md) |
| 02.07 | count ou for_each? | [📖 Aula](../trilhas/02-codigo-reutilizavel/count-e-for-each/README.md) | [🧪 Lab 02.07](../trilhas/02-codigo-reutilizavel/count-e-for-each/lab/README.md) |
| 02.08 | Blocos dynamic | [📖 Aula](../trilhas/02-codigo-reutilizavel/blocos-dynamic/README.md) | [🧪 Lab 02.08](../trilhas/02-codigo-reutilizavel/blocos-dynamic/lab/README.md) |
| 02.09 | Consumir um módulo | [📖 Aula](../trilhas/02-codigo-reutilizavel/consumir-modulo/README.md) | [🧪 Lab 02.09](../trilhas/02-codigo-reutilizavel/consumir-modulo/lab/README.md) |
| 02.10 | O que merece virar módulo? | [📖 Aula](../trilhas/02-codigo-reutilizavel/contrato-do-modulo/README.md) | [🧪 Lab 02.10](../trilhas/02-codigo-reutilizavel/contrato-do-modulo/lab/README.md) |
| 02.11 | Criar um módulo | [📖 Aula](../trilhas/02-codigo-reutilizavel/criar-modulo/README.md) | [🧪 Lab 02.11](../trilhas/02-codigo-reutilizavel/criar-modulo/lab/README.md) |
| 02.12 | Compor módulos | [📖 Aula](../trilhas/02-codigo-reutilizavel/compor-modulos/README.md) | [🧪 Lab 02.12](../trilhas/02-codigo-reutilizavel/compor-modulos/lab/README.md) |
| 02.13 | Configurações de provider e aliases | [📖 Aula](../trilhas/02-codigo-reutilizavel/providers-aliases/README.md) | [🧪 Lab 02.13](../trilhas/02-codigo-reutilizavel/providers-aliases/lab/README.md) |
| 02.14 | Versões e lockfile | [📖 Aula](../trilhas/02-codigo-reutilizavel/versoes-e-lockfile/README.md) | [🧪 Lab 02.14](../trilhas/02-codigo-reutilizavel/versoes-e-lockfile/lab/README.md) |
| 02.15 | Separar ambientes | [📖 Aula](../trilhas/02-codigo-reutilizavel/separar-ambientes/README.md) | [🧪 Lab 02.15](../trilhas/02-codigo-reutilizavel/separar-ambientes/lab/README.md) |
| 02.16 | Condições e checks | [📖 Aula](../trilhas/02-codigo-reutilizavel/condicoes-e-checks/README.md) | [🧪 Lab 02.16](../trilhas/02-codigo-reutilizavel/condicoes-e-checks/lab/README.md) |
| 02.17 | Testar o contrato do módulo | [📖 Aula](../trilhas/02-codigo-reutilizavel/terraform-test/README.md) | [🧪 Lab 02.17](../trilhas/02-codigo-reutilizavel/terraform-test/lab/README.md) |

## 03 · Operação segura

State, drift e mudanças em infraestrutura existente.

| Aula | Conceito | Aprender | Praticar |
| :-- | :-- | :-- | :-- |
| 03.01 | State remoto: onde fica o vínculo com a infraestrutura? | [📖 Aula](../trilhas/03-operacao-segura/migrar-state/README.md) | [🧪 Lab 03.01](../trilhas/03-operacao-segura/migrar-state/lab/README.md) |
| 03.02 | Locking: duas execuções, um state | [📖 Aula](../trilhas/03-operacao-segura/locking/README.md) | [🧪 Lab 03.02](../trilhas/03-operacao-segura/locking/lab/README.md) |
| 03.03 | Proteção do state: oculto no terminal não é secreto no arquivo | [📖 Aula](../trilhas/03-operacao-segura/proteger-state/README.md) | [🧪 Lab 03.03](../trilhas/03-operacao-segura/proteger-state/lab/README.md) |
| 03.04 | Drift: quando a infraestrutura muda por fora | [📖 Aula](../trilhas/03-operacao-segura/detectar-drift/README.md) | [🧪 Lab 03.04](../trilhas/03-operacao-segura/detectar-drift/lab/README.md) |
| 03.05 | Refresh-only: atualizar a visão, não o recurso | [📖 Aula](../trilhas/03-operacao-segura/refresh-only/README.md) | [🧪 Lab 03.05](../trilhas/03-operacao-segura/refresh-only/lab/README.md) |
| 03.06 | Importação: assumir gestão de um recurso existente | [📖 Aula](../trilhas/03-operacao-segura/importar/README.md) | [🧪 Lab 03.06](../trilhas/03-operacao-segura/importar/lab/README.md) |
| 03.07 | Refatoração: mudar o endereço sem trocar o objeto | [📖 Aula](../trilhas/03-operacao-segura/moved/README.md) | [🧪 Lab 03.07](../trilhas/03-operacao-segura/moved/lab/README.md) |
| 03.08 | Substituição: o que nasce antes de quê? | [📖 Aula](../trilhas/03-operacao-segura/substituicao/README.md) | [🧪 Lab 03.08](../trilhas/03-operacao-segura/substituicao/lab/README.md) |
| 03.09 | Prevent destroy: proteção declarada, não trava global | [📖 Aula](../trilhas/03-operacao-segura/prevent-destroy/README.md) | [🧪 Lab 03.09](../trilhas/03-operacao-segura/prevent-destroy/lab/README.md) |
| 03.10 | Ignore changes: quem tem a palavra sobre este campo? | [📖 Aula](../trilhas/03-operacao-segura/ignore-changes/README.md) | [🧪 Lab 03.10](../trilhas/03-operacao-segura/ignore-changes/lab/README.md) |
| 03.11 | Removed: deixar de gerenciar sem destruir | [📖 Aula](../trilhas/03-operacao-segura/removed/README.md) | [🧪 Lab 03.11](../trilhas/03-operacao-segura/removed/lab/README.md) |
| 03.12 | Falha no apply: o sucesso não é tudo ou nada | [📖 Aula](../trilhas/03-operacao-segura/falha-apply/README.md) | [🧪 Lab 03.12](../trilhas/03-operacao-segura/falha-apply/lab/README.md) |
| 03.13 | Recuperação de state: versão anterior não é rollback da AWS | [📖 Aula](../trilhas/03-operacao-segura/recuperar-state/README.md) | [🧪 Lab 03.13](../trilhas/03-operacao-segura/recuperar-state/lab/README.md) |
| 03.14 | Target: um recorte do grafo, não o fluxo normal | [📖 Aula](../trilhas/03-operacao-segura/target/README.md) | [🧪 Lab 03.14](../trilhas/03-operacao-segura/target/lab/README.md) |
| 03.15 | Outputs entre stacks: compartilhe só o necessário | [📖 Aula](../trilhas/03-operacao-segura/outputs-entre-stacks/README.md) | [🧪 Lab 03.15](../trilhas/03-operacao-segura/outputs-entre-stacks/lab/README.md) |

## 04 · OpenTofu

Compatibilidade, migração e diferenças sem repetir o Terraform.

| Aula | Conceito | Aprender | Praticar |
| :-- | :-- | :-- | :-- |
| 04.01 | O que é OpenTofu? | [📖 Aula](../trilhas/04-opentofu/o-que-e-opentofu/README.md) | [🧪 Lab 04.01](../trilhas/04-opentofu/o-que-e-opentofu/lab/README.md) |
| 04.02 | Ensaiar uma migração para OpenTofu | [📖 Aula](../trilhas/04-opentofu/migracao-segura/README.md) | [🧪 Lab 04.02](../trilhas/04-opentofu/migracao-segura/lab/README.md) |
| 04.03 | Criptografia nativa de state e plan | [📖 Aula](../trilhas/04-opentofu/criptografia-nativa/README.md) | [🧪 Lab 04.03](../trilhas/04-opentofu/criptografia-nativa/lab/README.md) |
| 04.04 | O que o init precisa saber? | [📖 Aula](../trilhas/04-opentofu/sources-e-avaliacao-antecipada/README.md) | [🧪 Lab 04.04](../trilhas/04-opentofu/sources-e-avaliacao-antecipada/lab/README.md) |
| 04.05 | Providers por região com for_each | [📖 Aula](../trilhas/04-opentofu/provedores-por-regiao/README.md) | [🧪 Lab 04.05](../trilhas/04-opentofu/provedores-por-regiao/lab/README.md) |
| 04.06 | Recursos opcionais com enabled | [📖 Aula](../trilhas/04-opentofu/recursos-opcionais/README.md) | [🧪 Lab 04.06](../trilhas/04-opentofu/recursos-opcionais/lab/README.md) |
| 04.07 | Recortar o plan com -exclude | [📖 Aula](../trilhas/04-opentofu/recorte-com-exclude/README.md) | [🧪 Lab 04.07](../trilhas/04-opentofu/recorte-com-exclude/lab/README.md) |
