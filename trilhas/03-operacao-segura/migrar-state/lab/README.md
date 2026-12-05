# Lab 03.01 · State remoto

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [Próxima →](../../locking/lab/README.md)

## Objetivo e hipótese

Preserve o endereço e o ID de um `terraform_data` ao trocar de backend. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

## Pré-requisitos e custo

Terraform 1.11+, AWS CLI e **bucket S3 privado, criptografado e com versionamento ativado**, criado à parte em um sandbox AWS dedicado, sem dados reais. Use um perfil de sandbox com permissões de listagem do bucket e acesso apenas ao prefixo exclusivo do exercício, inclusive ao arquivo de lock quando aplicável. O backend usa as credenciais do ambiente. Não copie credenciais para `-backend-config`, HCL, state ou Git.

```bash
export AWS_PROFILE=seu-perfil-de-sandbox
export AWS_REGION=us-east-1       # use a região real do bucket
export TFVG_STATE_BUCKET=nome-do-bucket-privado-do-sandbox
export TFVG_RUN_ID="$(date +%s)-$RANDOM"
aws sts get-caller-identity --query Account --output text
aws s3api head-bucket --bucket "$TFVG_STATE_BUCKET" --expected-bucket-owner ID_DA_CONTA_SANDBOX
aws s3api get-bucket-versioning --bucket "$TFVG_STATE_BUCKET"
```

Troque `ID_DA_CONTA_SANDBOX` pelo ID já conhecido e confirme que origem e destino são desse sandbox. Use um RUN_ID novo, não reaproveite chaves. Os objetos de backend, versões e chamadas ao S3 podem gerar pequeno custo; a trilha não cria nem apaga o bucket de backend inteiro.

## Preparar e executar

Use uma cópia isolada deste diretório `lab`. Guarde relatórios e state temporários fora do Git. Leia o HCL fornecido; ele prepara o cenário, mas não antecipa o experimento. Faça o desafio nesta pasta, não na raiz do repositório.

1. Execute `terraform init`, `terraform plan -out=baseline.tfplan` e `terraform show baseline.tfplan`. Confira **uma criação local** e execute `terraform apply baseline.tfplan`.
2. Execute `terraform state list` e `terraform state show terraform_data.lab`. Guarde o ID localmente.
3. Copie `backend.s3.tf.example` para `backend.tf` e rode o comando de migração abaixo. Leia a confirmação para copiar o state **somente** para a chave nova do exercício.

```bash
terraform init -migrate-state \
  -backend-config="bucket=$TFVG_STATE_BUCKET" \
  -backend-config="region=$AWS_REGION" \
  -backend-config="key=$TFVG_RUN_ID/03.01/terraform.tfstate" \
  -backend-config="use_lockfile=true"
terraform state show terraform_data.lab
terraform plan
```

4. Confirme que o ID é o mesmo e que não há mudanças. Não aplique se houver proposta de criar outro objeto.

## Resultado esperado

Mesmo ID, mesmo endereço e plan sem mudanças. Um objeto com a chave nova deve existir no bucket.

## Diagnóstico e reflexão

- O plan quer criar? Compare a chave efetiva e o endereço com a anotação do início.
- O backend recusou acesso? Confirme perfil, região e autorização na chave específica.
- A migração foi interrompida? Não aplique; confirme primeiro qual cópia contém o ID esperado.

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Revise e aplique um plano de destruição apenas para o `terraform_data`. Em seguida, remova no console S3 somente as versões e eventuais marcadores da chave exata desse lab, se a política do sandbox permitir. Não exclua o bucket pela trilha.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/backend/s3)
