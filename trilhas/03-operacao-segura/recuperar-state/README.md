# Aula 03.13 · Recuperação de state: versão anterior não é rollback da AWS

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../falha-apply/README.md) · [Próxima →](../target/README.md)

> **Objetivo:** Recuperar uma versão antiga do objeto de state em um ensaio isolado e avaliar o que o Terraform proporia.

<img src="assets/infografico.webp" alt="O que você recupera ao restaurar um snapshot?" width="72%">

## 🎯 O problema

Um snapshot pode apagar vínculos novos ou guardar fatos antigos. Restaurar sem conferir o ambiente real pode fazer o plano propor criar de novo recursos que ainda existem.

Um **snapshot** é uma fotografia do state num determinado momento, não um backup dos recursos. `serial` é a revisão registrada do arquivo, e `lineage` identifica a família daquele state. Use esses campos como pistas de histórico, não como autorização para sobrescrever o state ativo.

## ⚙️ Como funciona

Versionamento do bucket preserva versões do objeto de state. Investigue IDs, serial e lineage sem extrapolar: esses dados não comprovam que a AWS voltou no tempo. Em operação real, congele mudanças concorrentes, guarde o state atual e confirme a intenção antes de qualquer escrita. O exercício não sobrescreve o backend.

## 🧩 Exemplo interpretado

Se o snapshot V1 via o input `baseline` e V2 vê `segunda-versao`, abrir V1 num diretório local de ensaio fará o plan interpretar a diferença mesmo sem nenhum rollback no ambiente. Uma versão restaurada é evidência de um momento, não a verdade atual por definição.

## 👀 O que observar

Use `get-object --version-id` pra restaurar uma cópia local. Leia só o mínimo necessário; snapshots reais devem ser tratados como sensíveis.

## 🧪 Aplicação prática

[Lab 03.13](lab/README.md) · Baixe V1 e ensaie a recuperação em pasta isolada; o state ativo permanece V2.

## 🔎 Revisão

- Quais fatos não voltam ao passado com o snapshot?
- Que risco há em restaurar um state que não conhece as últimas criações?
- Que evidência você exige antes de qualquer escrita no backend?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/cli/commands/state/pull)
