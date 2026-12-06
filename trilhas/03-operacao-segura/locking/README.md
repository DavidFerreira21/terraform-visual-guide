# Aula 03.02 · Locking: duas execuções, um state

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../migrar-state/README.md) · [Próxima →](../proteger-state/README.md)

> **Objetivo:** Observar a segunda execução falhar ou aguardar enquanto a primeira mantém o lock do mesmo state.

<img src="assets/infografico.webp" alt="O que acontece quando duas operações disputam o state?" width="72%">

## 🎯 O problema

Dois processos que partem do mesmo snapshot podem tentar atualizar as mesmas referências. O lock coordena as operações que precisam dele naquele state; não impede mudanças pela API da AWS nem coordena chaves diferentes.

Pense no **lock de state** como uma reserva temporária: A avisa que está usando aquele state e B precisa esperar. Não é o [lockfile de versões](../../02-codigo-reutilizavel/versoes-e-lockfile/README.md), que registra quais pacotes instalar. Um lock **órfão** é o que ficou para trás depois que a execução terminou de forma anormal; confirme que não há processo ativo antes de considerar qualquer desbloqueio.

## ⚙️ Como funciona

No backend S3 com `use_lockfile=true`, o Terraform usa um objeto de lock associado àquela chave. Uma operação concorrente pode falhar imediatamente ou aguardar quando você passa `-lock-timeout`. Nunca use `-lock=false` para contornar outro processo nem `force-unlock` sem confirmar que o lock é realmente órfão.

## 🧩 Exemplo interpretado

Imagine A aberto na confirmação de apply e B rodando `terraform plan -lock-timeout=5s` na mesma raiz. Se A não encerrar a tempo, B deve desistir e mostrar dados do lock. Em outra chave, B poderia operar em paralelo, mas isso não é seguro se as duas configurações ainda gerenciarem o mesmo objeto externo.

## 👀 O que observar

Veja primeiro a saída de erro do Terraform. O identificador de lock é evidência para diagnóstico; não é sinal para derrubar o lock.

## 🧪 Aplicação prática

[Lab 03.02](lab/README.md) · Use dois terminais para observar a contenção real, sem criar infraestrutura.

## 🔎 Revisão

- Por que duas chaves diferentes têm locks independentes?
- Que ação externa à trilha não é coberta pelo lock?
- O que permite distinguir lock ativo de lock órfão?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/state/locking)
