# 04.02 · Ensaiar uma migração para OpenTofu

[← Anterior](../o-que-e-opentofu/README.md) · [↑ Camada 04](../README.md) · [🧪 Lab 04.02](lab/README.md) · [Próxima →](../criptografia-nativa/README.md)

<img src="assets/infografico.webp" alt="O state original fica protegido enquanto a cópia é ensaiada nos dois motores" width="85%">

**Objetivo:** verificar que o OpenTofu lê o state de um caso controlado e provar isso com um plan sem alterações, preservando o original.

A **linha de base** é a observação que você faz antes de trocar: neste caso um plan Terraform sem mudanças. Ela é sua referência para dizer se a cópia no OpenTofu se comportou igual. Use o [lab de comparação](../o-que-e-opentofu/lab/README.md) antes deste se ainda não instalou os dois programas.

## Troque uma coisa por vez

Antes de trocar o motor, deixe o plan original estável e guarde código, lockfile e state protegido. No primeiro ensaio, conserve as versões dos providers e dos módulos. Mudar o motor, refatorar o código e atualizar providers na mesma janela dificulta descobrir a origem de um diff.

No [lab](lab/README.md), Terraform escreve um state local de exemplo. O OpenTofu inicializa em outra pasta, sem reutilizar `.terraform/`, e precisa mostrar a mesma situação: nenhum recurso a criar, modificar ou excluir. Depois provocamos uma pequena mudança apenas na cópia. Isso verifica plan e escrita naquele recorte; não é garantia para qualquer versão ou stack. O lab também registra uma diferença que apareceu na inspeção do state original: o plan sem mudanças não garantiu que todos os comandos de leitura aceitassem o formato antigo.

## A ponte para um ambiente de verdade

Uma cópia do state com IDs reais **não isola os recursos reais**. Se apontar para as mesmas credenciais, o refresh ainda consulta aqueles recursos, e um apply pode alterá-los. Para ensaiar mudanças, use uma stack de sandbox com recursos realmente independentes. Proteja também os backups: podem conter valores sensíveis.

Num rollout real, pare os escritores antigos antes de entregar a chave do state ao novo motor. Compare versões, providers, registry, lockfile, backend, lock e consumidores de outputs. Gere planos novos com o executor novo. Se surgir uma alteração inesperada, pare antes de aplicar e procure a causa.

Se precisar voltar, não aponte o motor antigo pro state recém-escrito por tentativa. Preserve os dois snapshots e valide como recuperar em cópia. Se algum apply já mudou a infra real, o snapshot antigo pode não representá-la mais; trate isso como recuperação, não como simples troca de executável.

## Revise

1. Por que não atualizar a versão do provider junto com o motor?
2. Se a cópia do state aponta para um bucket de produção, o que ainda precisa ser isolado?
3. Por que um plan sem mudanças na cópia é um critério de entrada, não de garantia total?

## Referências oficiais

- [Guia de migração para OpenTofu](https://opentofu.org/docs/intro/migration/migration-guide/)
- [Migração de configurações interdependentes](https://opentofu.org/docs/intro/migration/multiple-configurations/)
- [Instalação standalone com validação de integridade](https://opentofu.org/docs/intro/install/standalone/)
