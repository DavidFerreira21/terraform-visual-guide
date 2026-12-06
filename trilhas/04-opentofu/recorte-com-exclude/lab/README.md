# 🧪 Lab 04.07 · Recortar o plan com -exclude

[↑ Aula](../README.md) · [Camada 04](../../README.md)

## O que você vai observar

O recorte elimina também o recurso dependente. O código do lab usa três recursos locais `terraform_data`. Não há AWS, credenciais ou apply.

## Passos

1. Em `lab/`, rode `tofu init` e `tofu plan`. Confira `terraform_data.base`, `terraform_data.app` e `terraform_data.auditoria` no plano de três criações.
2. Rode:

   ```bash
   tofu plan -exclude=terraform_data.base
   ```

   Procure apenas `terraform_data.auditoria` e um aviso sobre planejamento parcial. A ausência de `app` é consequência da dependência.
3. Compare com `tofu plan -target=terraform_data.app`: entram `app` e `base`. Por fim, rode `tofu plan` de novo para voltar à visão inteira.
4. Rode `terraform plan -exclude=terraform_data.base` e leia o erro de opção desconhecida. Não é necessário inicializar ou executar produção para ver essa diferença.

## Desafio

O que acontece se você excluir `app` em vez de `base`? Faça a previsão, rode `tofu plan -exclude=terraform_data.app` e confira que `base` não depende de `app`, portanto pode continuar no plano.

## Limpeza

Nada foi aplicado. Pode descartar a cópia do lab.
