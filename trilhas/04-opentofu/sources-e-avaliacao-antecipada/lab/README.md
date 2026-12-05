# Lab 04.04 · Escolher um source antes de planejar

[← Anterior](../../criptografia-nativa/lab/README.md) · [↑ Aula](../README.md) · [Camada 04](../../README.md)

**Hipótese:** os dois CLIs conseguem selecionar um módulo local a partir de um valor conhecido cedo, mas a declaração da variável muda na comparação.

**Ambiente:** Bash, OpenTofu **1.13.11**, Terraform **1.17.2**. Os módulos simulam dois perfis de S3 só com outputs. Não usam conta AWS, rede, state preexistente nem recursos cobráveis. Rode da pasta que contém [main.tf](main.tf).

## 1 · Separe os dois motores

```bash
tofu version
terraform version

mkdir estudo-tofu estudo-terraform
cp main.tf estudo-tofu/
cp main.tf estudo-terraform/
cp -R modules estudo-tofu/
cp -R modules estudo-terraform/
```

## 2 · Observe a seleção no OpenTofu

```bash
TF_VAR_variante=endurecido tofu -chdir=estudo-tofu init
TF_VAR_variante=endurecido tofu -chdir=estudo-tofu plan
```

Observe o caminho `modules/s3-endurecido` no init e a proposta de valor de `perfil` no plan. Não faça apply: o output proposto já comprova a seleção.

## 3 · Faça a contraprova no Terraform

```bash
TF_VAR_variante=endurecido terraform -chdir=estudo-terraform init
```

Na versão de comparação, o init falha porque a variável não é constante. Na **cópia do Terraform**, substitua o bloco `variable "variante"` inteiro pela variante em [const.tf.example](const.tf.example), sem duplicar o bloco. Repita:

```bash
TF_VAR_variante=endurecido terraform -chdir=estudo-terraform init
TF_VAR_variante=endurecido terraform -chdir=estudo-terraform plan
```

**Evidência:** agora o Terraform instala `modules/s3-endurecido` e propõe o mesmo output. O código dos módulos não mudou, só o contrato da variável na configuração raiz.

## Desafio, diagnóstico e limpeza

- Remova a seleção por ambiente (garanta que `TF_VAR_variante` esteja ausente) e rode init/plan em uma pasta nova. Qual perfil passa a ser escolhido?
- Se rodar plan com um valor diferente do init, por que não dá pra presumir que o outro módulo já foi instalado?
- Se a seleção vier de um ID calculado no apply, o que você proporia como alternativa conhecida antes do init?
- Exclua só as duas pastas de estudo; aqui não houve apply nem criação de bucket na AWS.

## Referências oficiais

- [OpenTofu: origens de módulos](https://opentofu.org/docs/v1.13/language/modules/sources/)
- [Terraform: origens de módulos e expressões](https://developer.hashicorp.com/terraform/language/modules/configuration#source-and-version-expressions)
