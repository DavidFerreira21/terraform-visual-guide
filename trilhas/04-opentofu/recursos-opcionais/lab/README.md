# 🧪 Lab 04.06 · Recursos opcionais com enabled

[↑ Aula](../README.md) · [Camada 04](../../README.md)

## O que você vai observar

Dois exemplos equivalentes: no OpenTofu, a instância opcional não tem índice; no Terraform, `count` cria zero ou uma instância numerada. Rode somente em uma cópia descartável do lab. Os fixtures usam `terraform_data` embutido, sem AWS ou downloads de providers.

## Passos

1. Em `lab/`, rode os dois plans de OpenTofu:

   ```bash
   tofu -chdir=opentofu init
   tofu -chdir=opentofu plan -var=ativar=true
   tofu -chdir=opentofu plan -var=ativar=false
   ```

   Procure `terraform_data.exemplo` no primeiro e o output `"desligado"` no segundo. Quando o state está vazio, a opção falsa não propõe criação.
2. No caso Terraform, rode:

   ```bash
   terraform -chdir=terraform init
   terraform -chdir=terraform plan -var=ativar=true
   terraform -chdir=terraform plan -var=ativar=false
   ```

   Observe o endereço `terraform_data.exemplo[0]` quando ativo. Se quiser reproduzir a diferença de linguagem, tente `terraform -chdir=opentofu validate` e veja que esse motor não aceita `enabled`.
3. Opcional, **somente no fixture local**: rode `tofu -chdir=opentofu apply -var=ativar=true`, confira que só há uma criação local e confirme. Depois rode `tofu -chdir=opentofu plan -var=ativar=false` e veja a destruição no resumo. Não aplique esse último plano.

## Desafio

Por que ler `terraform_data.exemplo.input` diretamente é errado quando o recurso está desativado? Encontre no código onde o output evita essa leitura.

## Limpeza

Se fez o passo opcional, rode `tofu -chdir=opentofu destroy -var=ativar=true` na cópia, leia o plano e confirme apenas `terraform_data.exemplo`. Sem o passo opcional, nada foi criado.
