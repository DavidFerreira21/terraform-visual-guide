# 🧪 Lab 01.07 · Primeiro ciclo: init, fmt, validate, plan e apply

[← Lab 01.06](../../referencias-grafo/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.08 →](../../ler-plan/lab/README.md)

## Objetivo e hipótese

Crie um único bucket S3 **vazio**, com versionamento e bloqueio de acesso público. O plan deve listar só os três endereços da aula. Este é o primeiro apply com o provider AWS em Fundamentos. O mesmo HCL funciona nos dois modos descritos abaixo.

**Ambiente e custo (AWS real):** conta AWS de sandbox autorizada, região `us-east-1`, Terraform, AWS CLI e permissões S3 compatíveis. Bucket sem objetos evita armazenamento de dados, mas APIs podem gerar cobrança. Não envie arquivos. Use uma cópia nova de [main.tf](main.tf); aulas 01.10 e 01.11 reutilizam esta mesma cópia e seu state se você seguir direto.

## 1 · Escolha um modo e confirme a identidade

- **Sem conta AWS:** siga o [guia do AWS Emulator](../../../../docs/aws-emulator.md). Abra uma cópia limpa deste lab na sessão local, rode `aws sts get-caller-identity` e confira a conta local mostrada pelo script. Não faça login no SSO, não use perfil real e não redefina `TF_VAR_sandbox_account_id`. Prossiga ao passo 2.
- **Com conta AWS:** use o procedimento de sandbox abaixo.

### Somente na AWS real

Siga o [guia de ambiente AWS](../../../../docs/ambiente-aws.md) para escolher `AWS_PROFILE`. Defina `TF_VAR_sandbox_account_id` com os 12 dígitos da conta de sandbox que você já conferiu no console. No Bash, a sintaxe é `export TF_VAR_sandbox_account_id="ID_DA_SANDBOX"`; no PowerShell, `$env:TF_VAR_sandbox_account_id = "ID_DA_SANDBOX"`. Substitua o texto de exemplo.

```bash
aws sts get-caller-identity
```

Compare o campo `Account` com a conta esperada. Se não bater, pare. Abra no terminal a cópia de `trilhas/01-fundamentos/primeiro-ciclo/lab` e anote onde ela está. No `main.tf`, personalize apenas a tag `Project` ou acrescente `Environment = "sandbox"`. Preserve os bloqueios de acesso público.

## 2 · Revise a proposta antes de aplicar

```bash
terraform init
terraform fmt
terraform validate
terraform plan -out=lab.tfplan
terraform show lab.tfplan
```

Prossiga só se o plano tiver **3 a adicionar, 0 a alterar, 0 a destruir** e os endereços forem `aws_s3_bucket.aula`, `aws_s3_bucket_versioning.aula` e `aws_s3_bucket_public_access_block.aula`. Confira também os quatro bloqueios de acesso público com valor `true`.

## 3 · Aplique e observe

```bash
terraform apply lab.tfplan
terraform output -raw bucket_nome
```

O apply do plano salvo **não pede outra confirmação**. Copie o nome retornado, substitua `NOME_DO_BUCKET` abaixo e compare as duas evidências:

```bash
aws s3api get-bucket-versioning --bucket "NOME_DO_BUCKET" --region us-east-1
terraform plan
```

Espere `Status: Enabled` no S3 e `No changes` no Terraform. Não envie arquivos ao bucket. Os labs 01.08 e 01.09 são locais e usam outras pastas; os labs 01.10 e 01.11 voltam a **esta** pasta.

## Evidência e diagnóstico

- [ ] O plan inicial criava só os três endereços de sandbox; o plan seguinte não propõe mudanças.
- [ ] A consulta S3, no ambiente escolhido, devolve `Status: Enabled` para o bucket criado.
- Se o plan listar algo extra, você está na raiz correta e o state está isolado?
- Se o apply negar uma operação, confira permissões de sandbox e rode outro plan antes de tentar corrigir; algumas ações já podem ter concluído.
- Se o plano salvo ficar desatualizado, revise uma nova proposta em vez de reenviar o arquivo anterior.

## Limpeza

Só mantenha o bucket se for seguir agora pras aulas 01.10 e 01.11. Caso encerre, revise com `terraform plan -destroy`, confirme os três endereços do lab e rode `terraform destroy` na mesma pasta. Não use `force_destroy`. Apague o arquivo `lab.tfplan` quando terminar; não apague o state antes da limpeza.

## 🔗 Referência

- [Terraform: fluxo principal](https://developer.hashicorp.com/terraform/intro/core-workflow)
