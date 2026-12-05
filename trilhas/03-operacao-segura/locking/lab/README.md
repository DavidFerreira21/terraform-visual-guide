# Lab 03.02 · Locking de state

[⌂ Início](../../../../README.md) · [Camada 03](../../README.md) · [Voltar à aula](../README.md) · [← Anterior](../../migrar-state/lab/README.md) · [Próxima →](../../proteger-state/lab/README.md)

## Objetivo e hipótese

Use dois terminais para observar a contenção real, sem criar infraestrutura. Antes de começar, escreva o que você espera observar e como distinguir um resultado seguro de uma conclusão incompleta.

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

1. Inicialize no terminal A com a chave exclusiva do exercício:

```bash
terraform init \
  -backend-config="bucket=$TFVG_STATE_BUCKET" \
  -backend-config="region=$AWS_REGION" \
  -backend-config="key=$TFVG_RUN_ID/03.02/terraform.tfstate" \
  -backend-config="use_lockfile=true"
terraform apply
```

2. Leia o plan do terminal A e deixe o prompt de confirmação **em aberto**. Não confirme ainda. No terminal B, abra a **mesma pasta** e execute `terraform plan -lock-timeout=5s`.
3. Registre a falha de aquisição do lock. Se A ainda não tiver aberto o prompt, aguarde e repita B.
4. Responda `no` em A. Rode B de novo e confirme que agora consegue gerar o plan. Não é necessário aplicar nada.

## Resultado esperado

O terminal B falha enquanto A está no prompt e volta a planejar depois que A encerra normalmente.

## Diagnóstico e reflexão

- As duas execuções apontam realmente para o mesmo bucket e chave?
- A é o processo que mantém o lock ou já saiu do prompt?
- Se a permissão de lockfile falhar, há Get/Put/Delete apenas para a chave de lock autorizada?

## Critérios e limpeza

- Compare a hipótese com o resultado observado e explique a diferença, se houver.
- Registre a evidência usando apenas endereços, símbolos de plan ou valores fictícios.
- Responda `no` a qualquer prompt ainda aberto. Confirme que o objeto de lock foi liberado pelo próprio Terraform. Se o backend chegou a criar objetos, remova apenas as versões da chave exclusiva depois de finalizar as duas operações.

[Documentação oficial do Terraform](https://developer.hashicorp.com/terraform/language/state/locking)
