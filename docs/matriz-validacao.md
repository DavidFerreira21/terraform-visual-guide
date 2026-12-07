# Matriz de validação

[⌂ Início](../README.md) · [Catálogo](catalogo.md)

**Revisão estática não é homologação na AWS.** Os checks locais e seus limites estão abaixo. Nenhum recurso AWS foi provisionado para esta entrega.

| Aula | Estrutura | Comportamento local verificado |
| :--- | :--- | :--- |
| [01.01](../trilhas/01-fundamentos/infraestrutura-como-codigo/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: plan inicial, apply, no-op, alteração e limpeza. |
| [01.02](../trilhas/01-fundamentos/anatomia-projeto/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: troca de nome e divisão de arquivos sem alterações no plano. |
| [01.03](../trilhas/01-fundamentos/ler-hcl/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: comparação do valor referenciado com o literal. |
| [01.04](../trilhas/01-fundamentos/providers/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [01.05](../trilhas/01-fundamentos/aws-emulator/lab/README.md) | Aula, infográfico e roteiro | AWS Emulator 1.0.1109, Linux: sessão isolada, identidade local e lista inicial de buckets verificadas; sem conta AWS. [Evidência CI](https://github.com/DavidFerreira21/terraform-visual-guide/actions/runs/47819724476). |
| [01.06](../trilhas/01-fundamentos/resources-data-sources/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, provider AWS 5.100.0, AWS Emulator 1.0.1109: leitura de identidade; tag no plan; tirada a declaração, nenhuma criação proposta. [Evidência CI](https://github.com/DavidFerreira21/terraform-visual-guide/actions/runs/47819724476). Sem homologação na AWS real. |
| [01.07](../trilhas/01-fundamentos/referencias-grafo/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, provider AWS 5.100.0, AWS Emulator 1.0.1109: grafo antes/depois, plan com dois recursos e dependência preservada após reordenar. [Evidência CI](https://github.com/DavidFerreira21/terraform-visual-guide/actions/runs/47819724476). Sem homologação na AWS real. |
| [01.08](../trilhas/01-fundamentos/primeiro-ciclo/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, provider AWS 5.100.0, AWS Emulator 1.0.1109: criação do S3 e proteções, versionamento Enabled e novo plan sem mudanças. [Evidência CI](https://github.com/DavidFerreira21/terraform-visual-guide/actions/runs/47819724476). Sem homologação na AWS real. |
| [01.09](../trilhas/01-fundamentos/ler-plan/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: plan de atualização e de substituição; limpeza local. |
| [01.10](../trilhas/01-fundamentos/known-after-apply/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: literal, null, desconhecido e rejeição de chave desconhecida. |
| [01.11](../trilhas/01-fundamentos/codigo-state-real/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, provider AWS 5.100.0, AWS Emulator 1.0.1109: endereço e ID conferidos no state e na API local. [Evidência CI](https://github.com/DavidFerreira21/terraform-visual-guide/actions/runs/47819724476). Sem homologação na AWS real. |
| [01.12](../trilhas/01-fundamentos/destruicao-segura/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, provider AWS 5.100.0, AWS Emulator 1.0.1109: três remoções previstas; state vazio e bucket ausente na API local. [Evidência CI](https://github.com/DavidFerreira21/terraform-visual-guide/actions/runs/47819724476). Sem homologação na AWS real. |
| [02.01](../trilhas/02-codigo-reutilizavel/precedencia-variaveis/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: precedência; configuração apresentou o valor esperado. |
| [02.02](../trilhas/02-codigo-reutilizavel/tipos-e-defaults/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: tipos e defaults em plan. |
| [02.03](../trilhas/02-codigo-reutilizavel/validar-entradas/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: entrada válida e rejeição esperada de entrada inválida. |
| [02.04](../trilhas/02-codigo-reutilizavel/locals-e-outputs/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: locals e outputs em plan. |
| [02.05](../trilhas/02-codigo-reutilizavel/expressoes/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: expressões e transformação em plan. |
| [02.06](../trilhas/02-codigo-reutilizavel/funcoes/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: funções e valores resultantes em plan. |
| [02.07](../trilhas/02-codigo-reutilizavel/count-e-for-each/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: aplicação local e comparação de endereços ao remover item. |
| [02.08](../trilhas/02-codigo-reutilizavel/blocos-dynamic/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [02.09](../trilhas/02-codigo-reutilizavel/consumir-modulo/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: consumo de módulo por plan local. |
| [02.10](../trilhas/02-codigo-reutilizavel/contrato-do-modulo/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [02.11](../trilhas/02-codigo-reutilizavel/criar-modulo/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [02.12](../trilhas/02-codigo-reutilizavel/compor-modulos/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [02.13](../trilhas/02-codigo-reutilizavel/providers-aliases/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [02.14](../trilhas/02-codigo-reutilizavel/versoes-e-lockfile/lab/README.md) | Aula, infográfico e roteiro | Roteiro e formatação conferidos; execução depende de acesso ao Registry. |
| [02.15](../trilhas/02-codigo-reutilizavel/separar-ambientes/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: dev e prod com states locais independentes e limpeza. |
| [02.16](../trilhas/02-codigo-reutilizavel/condicoes-e-checks/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: execução local e falha esperada de postcondition. |
| [02.17](../trilhas/02-codigo-reutilizavel/terraform-test/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: dois testes de contrato aprovados. |
| [03.01](../trilhas/03-operacao-segura/migrar-state/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.02](../trilhas/03-operacao-segura/locking/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.03](../trilhas/03-operacao-segura/proteger-state/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: demonstrado valor sensitive armazenado no state; somente dado fictício. |
| [03.04](../trilhas/03-operacao-segura/detectar-drift/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.05](../trilhas/03-operacao-segura/refresh-only/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.06](../trilhas/03-operacao-segura/importar/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.07](../trilhas/03-operacao-segura/moved/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: mudança de endereço com ID preservado. |
| [03.08](../trilhas/03-operacao-segura/substituicao/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: ordem de substituição observada. |
| [03.09](../trilhas/03-operacao-segura/prevent-destroy/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: bloqueio e limite de prevent_destroy observados. |
| [03.10](../trilhas/03-operacao-segura/ignore-changes/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.11](../trilhas/03-operacao-segura/removed/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.12](../trilhas/03-operacao-segura/falha-apply/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: falha parcial controlada e retomada com novo plan. |
| [03.13](../trilhas/03-operacao-segura/recuperar-state/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [03.14](../trilhas/03-operacao-segura/target/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2, local: plan direcionado comparado ao completo. |
| [03.15](../trilhas/03-operacao-segura/outputs-entre-stacks/lab/README.md) | Aula, infográfico e roteiro | Roteiro documentado. Etapa dependente da AWS não executada. |
| [04.01](../trilhas/04-opentofu/o-que-e-opentofu/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2 e OpenTofu 1.13.11, local: configuração simples comparada sem AWS. |
| [04.02](../trilhas/04-opentofu/migracao-segura/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2 → OpenTofu 1.13.11, local: cópia isolada, no-op inicial e escrita apenas na cópia. |
| [04.03](../trilhas/04-opentofu/criptografia-nativa/lab/README.md) | Aula, infográfico e roteiro | OpenTofu 1.13.11, local: migração, state e plan cifrados e leitura rejeitada com chave errada. |
| [04.04](../trilhas/04-opentofu/sources-e-avaliacao-antecipada/lab/README.md) | Aula, infográfico e roteiro | Terraform 1.17.2 e OpenTofu 1.13.11, local: diferença de declaração para source derivado de variável. |
| [04.05](../trilhas/04-opentofu/provedores-por-regiao/lab/README.md) | Aula, infográfico e roteiro | OpenTofu 1.13.11 e Terraform 1.17.2, local: provider embutido iterado; duas criações propostas no OpenTofu e erro de sintaxe esperado no Terraform. Sem AWS. |
| [04.06](../trilhas/04-opentofu/recursos-opcionais/lab/README.md) | Aula, infográfico e roteiro | OpenTofu 1.13.11 e Terraform 1.17.2, local: endereços sem índice e com count; false em state vazio e proposta de destruição após criação local. Limpeza executada. |
| [04.07](../trilhas/04-opentofu/recorte-com-exclude/lab/README.md) | Aula, infográfico e roteiro | OpenTofu 1.13.11 e Terraform 1.17.2, local: plan completo, exclude com dependentes fora e target com dependências dentro; Terraform rejeitou a flag exclude. |
