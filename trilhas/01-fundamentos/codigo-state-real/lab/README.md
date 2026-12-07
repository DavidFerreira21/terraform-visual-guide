# 🧪 Lab 01.10 · Código, state e infraestrutura real

[← Lab 01.09](../../known-after-apply/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.11 →](../../destruicao-segura/lab/README.md)

## Objetivo e hipótese

Localize o mesmo bucket em três lugares. O endereço do recurso deve coincidir entre código e state; o nome do bucket deve coincidir entre state e AWS.

**Ambiente e custo:** use a **mesma pasta e o mesmo state** do [Lab 01.07](../../primeiro-ciclo/lab/README.md), que deve ter sido concluído e não destruído. Não há outro apply neste lab. O bucket vazio continua ativo até o cleanup ou até o Lab 01.11. Se você já o excluiu, recrie a linha de base pelo Lab 01.07; não use buckets de terceiros.

**Se veio pelo AWS Emulator:** use a mesma instância, o mesmo terminal local e a mesma cópia do 01.07. Não faça login na AWS real. Use apenas AWS CLI para a consulta no emulador, que não tem Console AWS.

## Experimento

1. Na pasta do Lab 01.07, leia `main.tf`; anote o endereço local e o prefixo. Confirme o perfil esperado com `aws sts get-caller-identity`.
2. Consulte os endereços e o objeto registrado pelo Terraform:

   ```bash
   terraform state list
   terraform state show aws_s3_bucket.aula
   ```

   Anote o `id`, sem copiar outros campos do state. Se não encontrar o endereço, pare e confira a pasta do lab 01.07.
3. Rode `terraform output -raw bucket_nome`. Com esse valor, rode `aws s3api get-bucket-versioning --bucket "<nome-do-bucket>" --region us-east-1` ou abra o próprio bucket no Console AWS.
4. Localize a associação ao bucket em `terraform state show aws_s3_bucket_versioning.aula`. Desenhe três caixas: HCL, state e API. Ligue endereço e ID com setas diferentes.

## Evidência e diagnóstico

- [ ] Seu desenho mostra que `aula` é o nome local e que o ID registrado é o nome consultado na AWS.
- Se `state list` estiver vazio, você abriu a mesma raiz que criou o bucket?
- Se o AWS CLI negar acesso ao mesmo ID, confira a conta e o perfil antes de assumir que ele foi excluído.
- Se o resultado externo não bater com o state, por que editar o JSON na mão não é a correção?

## Limpeza

Se seguir para o [Lab 01.11](../../destruicao-segura/lab/README.md), preserve state e bucket. Caso contrário, siga o cleanup do Lab 01.07 na pasta original após revisar `terraform plan -destroy`.

## 🔗 Referência

- [Terraform: propósito do state](https://developer.hashicorp.com/terraform/language/state/purpose)
