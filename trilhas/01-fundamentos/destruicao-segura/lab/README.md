# 🧪 Lab 01.12 · Como funciona a destruição

[← Lab 01.11](../../codigo-state-real/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md)

## Objetivo e hipótese

Remova o bucket vazio do Lab 01.08 sem atingir outro projeto. O plan precisa mostrar só os endereços daquela aula, e a evidência final combina state e consulta ao S3.

**Ambiente e custo:** mesma conta AWS de sandbox, mesma pasta e mesmo state do [Lab 01.08](../../primeiro-ciclo/lab/README.md). O lab não cria infraestrutura adicional. Se você já limpou o bucket, retome desde 01.08 em uma sandbox nova ou apenas examine um plano capturado: não use um bucket existente.

**Se veio pelo AWS Emulator:** use a mesma instância, o mesmo terminal local e a mesma cópia do 01.08. Não faça login na AWS real. Use apenas AWS CLI para a consulta no emulador, que não tem Console AWS.

## Experimento

1. Rode `aws sts get-caller-identity` e compare com sua conta esperada. Rode `terraform state list`. Anote o bucket com `terraform output -raw bucket_nome` antes de removê-lo.
2. Salve e confira a proposta de remoção:

   ```bash
   terraform plan -destroy -out=destruicao.tfplan
   terraform show destruicao.tfplan
   ```

   O plano deve ter **0 a adicionar, 0 a alterar, 3 a destruir**, exatamente `aws_s3_bucket.aula`, `aws_s3_bucket_versioning.aula` e `aws_s3_bucket_public_access_block.aula`. Se o número divergir após uma falha parcial, pare e investigue quais endereços restaram; não adote a contagem como substituto da identificação.
3. Se o plano estiver correto, escolha `terraform apply destruicao.tfplan` (sem nova confirmação) ou, se preferir a confirmação interativa, rode `terraform destroy` e **revise o novo plano**. Não use `-auto-approve`.
4. Rode `terraform state list` e confirme que não há endereços. Com a mesma credencial que conseguia listar o bucket antes, confira também que ele não aparece em `aws s3api list-buckets --query "Buckets[].Name"` (na sandbox, você também pode conferir pelo Console AWS). Opcional: compare a resposta de `aws s3api head-bucket --bucket "<nome-do-bucket>" --region us-east-1` antes e depois. Uma resposta 403 isolada não prova exclusão.

## Evidência e diagnóstico

- [ ] A destruição citou apenas os endereços da aula e o bucket sumiu da visualização do S3.
- Se a AWS indicar que o bucket não está vazio, não force a exclusão. Identifique quem colocou os objetos e versões ali.
- Se o plano salvo estiver desatualizado, nada autoriza aplicar uma proposta diferente sem revisar de novo.
- Se o state estiver vazio mas o bucket ainda existir, qual vínculo pode ter sido apagado sem destruir o recurso?

## Limpeza

A remoção do teste já é a limpeza. Apague os arquivos de plano salvos, não os publique e não mexa no backend ou no state de outras pastas.

## 🔗 Referência

- [Terraform: comando destroy](https://developer.hashicorp.com/terraform/cli/commands/destroy)
