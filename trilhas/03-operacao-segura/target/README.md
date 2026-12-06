# Aula 03.14 · Target: um recorte do grafo, não o fluxo normal

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../recuperar-state/README.md) · [Próxima →](../outputs-entre-stacks/README.md)

> **Objetivo:** Demonstrar que targeting pode esconder mudanças relevantes e usar o plano completo como verificação final.

<img src="assets/infografico.webp" alt="Que parte do plano fica de fora com -target?" width="72%">

## 🎯 O problema

Um cenário excepcional pode exigir foco numa parte do grafo. Tornar isso padrão na pipeline quebra a premissa de avaliar o conjunto pretendido de mudanças.

## ⚙️ Como funciona

`-target=ENDERECO` restringe o planejamento ao alvo e aos objetos dos quais ele depende. Dependentes a jusante e recursos independentes não são garantidos nesse recorte. Use só para situações excepcionais; em seguida volte ao plan completo.

## 🧩 Exemplo interpretado

`app` usa a saída de `base`; `independent` não se conecta aos dois. `-target=terraform_data.app` mostra app e base, mas não a mudança independente. Ao reabrir o plan sem a opção, a terceira ação volta a aparecer.

## 👀 O que observar

Registre os endereços em cada plan. O aviso de targeting reforça o risco, mas o dado principal é quais mudanças ficaram de fora.

## 🧪 Aplicação prática

[Lab 03.14](lab/README.md) · Planeje um recurso com uma dependência, mais um recurso independente fora do recorte.

## 🔎 Revisão

- Alvo inclui necessariamente todos os dependentes?
- O que não ver num plan direcionado prova sobre o restante?
- Qual é a checagem de saída depois de qualquer uso excepcional?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/cli/commands/plan)
