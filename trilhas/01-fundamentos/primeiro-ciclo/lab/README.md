# 🧪 Lab 01.07 · Primeiro ciclo: init, fmt, validate, plan e apply

[← Lab 01.06](../../referencias-grafo/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.08 →](../../ler-plan/lab/README.md)

## Objetivo e hipótese

Crie um único bucket S3 **vazio**, com versionamento e bloqueio de acesso público. O plan deve listar só os três endereços da aula. Este é o primeiro apply AWS de Fundamentos.

**Ambiente e custo:** conta AWS de sandbox autorizada, região `us-east-1`, Terraform, AWS CLI e permissões S3 compatíveis. Bucket sem objetos evita armazenamento de dados, mas APIs podem gerar cobrança. Não envie arquivos. Use uma cópia nova de [main.tf](main.tf); aulas 01.10 e 01.11 reutilizam esta mesma cópia e seu state se você seguir direto.

## Experimento

1. Selecione o perfil de sandbox em `AWS_PROFILE`, defina `TF_VAR_sandbox_account_id` e confira `aws sts get-caller-identity --profile "$AWS_PROFILE"`. Pare se a conta estiver errada.
2. Personalize apenas a tag `Project` ou acrescente `Environment = "sandbox"`. Preserve todos os bloqueios de acesso público.
3. Rode `terraform init`, `terraform fmt` e `terraform validate`.
4. Rode `terraform plan -out=lab.tfplan` e `terraform show lab.tfplan`. Prossiga somente se tiver **3 a adicionar, 0 a alterar, 0 a destruir**: bucket, configuração de versionamento e bloqueio de acesso público.
5. Rode `terraform apply lab.tfplan`. Esse comando não pede confirmação. Depois rode `terraform output -raw bucket_nome` e use o valor para verificar a configuração com `aws s3api get-bucket-versioning --bucket "<nome-do-bucket>" --region us-east-1`. Rode um segundo `terraform plan`.

## Evidência e diagnóstico

- [ ] O plan inicial criava só os três endereços de sandbox; o plan seguinte não propõe mudanças.
- [ ] A consulta AWS devolve `Status: Enabled` para o bucket criado.
- Se o plan listar algo extra, você está na raiz correta e o state está isolado?
- Se o apply negar uma operação, confira permissões de sandbox e rode outro plan antes de tentar corrigir; algumas ações já podem ter concluído.
- Se o plano salvo ficar desatualizado, revise uma nova proposta em vez de reenviar o arquivo anterior.

## Limpeza

Só mantenha o bucket se for seguir agora pras aulas 01.10 e 01.11. Caso encerre, revise com `terraform plan -destroy`, confirme os três endereços do lab e rode `terraform destroy` na mesma pasta. Não use `force_destroy`. Apague o arquivo `lab.tfplan` quando terminar; não apague o state antes da limpeza.

## 🔗 Referência

- [Terraform: fluxo principal](https://developer.hashicorp.com/terraform/intro/core-workflow)
