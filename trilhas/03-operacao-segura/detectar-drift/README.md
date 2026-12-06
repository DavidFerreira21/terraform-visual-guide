# Aula 03.04 · Drift: quando a infraestrutura muda por fora

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../proteger-state/README.md) · [Próxima →](../refresh-only/README.md)

> **Objetivo:** Induzir uma mudança fora do Terraform e escolher conscientemente entre desfazer ou adotar o novo valor.

<img src="assets/infografico.webp" alt="O que o plan mostra quando alguém muda a AWS?" width="85%">

## 🎯 O problema

Uma intervenção em console pode resolver uma urgência sem atualizar o repositório. No próximo plan, a discrepância precisa ser interpretada: a intenção antiga continua correta ou o código deveria acompanhar o que mudou?

**Drift** é quando o que existe diverge do que você declarou, por exemplo após alguém alterar uma tag direto no console. **Refresh** é a consulta que atualiza a visão do Terraform para comparar essas duas situações. Uma mudança deliberada de HCL, por si só, não é uma alteração externa.

## ⚙️ Como funciona

Com refresh padrão, o Terraform consulta objetos do state antes de calcular ações. Compare o valor encontrado, a configuração desejada e as ações propostas. Um drift detectado nem sempre pede intervenção imediata; outras ferramentas podem ser donas daquele atributo.

## 🧩 Exemplo interpretado

Código: `Mode = original`. AWS: `Mode = manual`, depois de uma intervenção no console. Se a ação proposta é `manual → original`, o Terraform não está pedindo uma mudança de código: está propondo reverter a alteração externa. Se a intervenção é a nova intenção, atualize o código e reveja o plan.

## 👀 O que observar

Leia a notificação de mudanças externas, quando exibida, e a proposta do plan. Confirme especificamente a ação sobre a tag em vez de confiar só no resumo.

## 🧪 Aplicação prática

[Lab 03.04](lab/README.md) · Provoque drift só na tag Mode de um bucket vazio de sandbox.

## 🔎 Revisão

- Que diferença existe entre um diff no HCL e uma mudança feita pelo console?
- Como verificar se o plan pretende restaurar a tag?
- Quando é melhor revisar o código, não reverter o recurso?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/tutorials/state/resource-drift)
