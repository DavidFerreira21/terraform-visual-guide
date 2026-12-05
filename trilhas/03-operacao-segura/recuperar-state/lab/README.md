# Lab 03.13 · Recuperar state

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../falha-apply/lab/README.md) · [Próxima →](../../target/lab/README.md)

## Objetivo e hipótese

Baixe V1 e ensaie a recuperação em pasta isolada; o state ativo permanece V2. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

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

1. Inicialize com a chave exclusiva:

```bash
KEY="$TFVG_RUN_ID/03.13/terraform.tfstate"
terraform init \
  -backend-config="bucket=$TFVG_STATE_BUCKET" \
  -backend-config="region=$AWS_REGION" \
  -backend-config="key=$KEY" \
  -backend-config="use_lockfile=true"
```

2. Revise `terraform plan -out=v1.tfplan` e aplique, depois altere o input local de `baseline` para `segunda-versao`. Revise e aplique `v2.tfplan` também. Só há surrogate local; o bucket de backend é preexistente.
3. Confira a chave exata e as versões; copie o ID da versão mais antiga dessa chave, não de outra:

```bash
aws s3api list-object-versions --bucket "$TFVG_STATE_BUCKET" --prefix "$KEY"
mkdir -p ensaio
cp main.tf ensaio/main.tf
read -r OLD_VERSION   # informe o VersionId de V1 da chave exata
aws s3api get-object --bucket "$TFVG_STATE_BUCKET" --key "$KEY" \
  --version-id "$OLD_VERSION" ensaio/terraform.tfstate
```

4. Rode `terraform -chdir=ensaio init` e `terraform -chdir=ensaio plan`. Em outra linha, rode `terraform plan` na raiz do lab. **Não aplique** o plano do ensaio. A pasta de ensaio não contém `backend.tf`.

## Resultado esperado

Plano contra V1 isolada propõe mudança para o input atual; o plano contra V2 ativa não propõe mudança. Nenhum state remoto foi sobrescrito.

## Diagnóstico e reflexão

- O bucket tem versionamento ativo e duas versões distintas da chave exata?
- Você copiou somente main.tf, sem o backend?
- A diferença entre os plans vem da versão do state ou de HCL diferente entre pastas?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Na raiz, revise e destrua somente o surrogate de V2. Apague a cópia local do ensaio. Depois retire apenas versões e marcadores da chave S3 exclusiva deste lab, se permitido, sem excluir o bucket.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/cli/commands/state/pull)
