# Lab 04.02 · Migrar uma cópia descartável do state

[← Anterior](../../o-que-e-opentofu/lab/README.md) · [↑ Aula](../README.md) · [Próximo lab →](../../criptografia-nativa/lab/README.md)

**Hipótese:** no par testado, a cópia de um state local contendo `terraform_data` pode ser lida pelo OpenTofu sem substituir o recurso.

**Ambiente:** Bash, Terraform **1.17.2** e OpenTofu **1.13.11** foram usados neste recorte. Instale pelos canais oficiais e confira a verificação de assinatura e checksum. O lab só usa o recurso embutido; não copia state real, não usa AWS e não gera cobrança. Execute a partir da pasta que contém [main.tf](main.tf).

## 1 · Produza a linha de base com Terraform

```bash
umask 077
terraform version
tofu version

mkdir origem-terraform ensaio-tofu
cp main.tf origem-terraform/

terraform -chdir=origem-terraform init
terraform -chdir=origem-terraform plan -out=criar.tfplan
terraform -chdir=origem-terraform show -no-color criar.tfplan
```

Confirme que o único recurso novo é o `terraform_data.intencao`, sem rede nem APIs externas. Só então:

```bash
terraform -chdir=origem-terraform apply criar.tfplan
terraform -chdir=origem-terraform plan -detailed-exitcode
terraform -chdir=origem-terraform output -raw id_da_intencao
```

Anote o ID; espere `No changes`. Com `-detailed-exitcode`, `0` significa sem mudança, `2` mudança proposta e `1` erro.

## 2 · Teste a cópia com OpenTofu

```bash
cp origem-terraform/main.tf origem-terraform/terraform.tfstate ensaio-tofu/

tofu -chdir=ensaio-tofu init
tofu -chdir=ensaio-tofu plan -detailed-exitcode
tofu -chdir=ensaio-tofu output -raw id_da_intencao
```

**Critério:** o plan sai com código `0` e o ID é igual ao anotado. Se não for, não siga para o apply.

> **Diferença observada nesse par:** antes da primeira escrita do OpenTofu, `tofu state show terraform_data.intencao` no ensaio pode falhar com `unsupported attribute "store"`. Na configuração testada, o plan e a leitura do output funcionaram, e `state show` passou depois que o OpenTofu gravou a cópia. Não contorne um erro semelhante em outro ambiente aplicando às cegas: este ensaio é local e tem origem preservada.

## 3 · Mude só o ensaio

```bash
tofu -chdir=ensaio-tofu plan -var=ambiente=teste -out=ajuste.tfplan
tofu -chdir=ensaio-tofu show -no-color ajuste.tfplan
```

Revise que o input e o output mudam, sem adição, substituição nem destruição. Aplique apenas o plano salvo do OpenTofu nesse diretório e compare os outputs:

```bash
tofu -chdir=ensaio-tofu apply ajuste.tfplan
tofu -chdir=ensaio-tofu state show terraform_data.intencao
tofu -chdir=ensaio-tofu output -raw nome
terraform -chdir=origem-terraform output -raw nome
```

**Evidência:** o ensaio diz `pagamentos-teste` e a origem continua `pagamentos-sandbox`.

## Diagnóstico, desafio e limpeza

- Se o plan do ensaio propuser criar o recurso, o state está mesmo na pasta em que o motor executou?
- Reordene os arquivos ou ajuste um comentário; o plan deve mudar?
- Por que o Terraform lê **a origem preservada**, e não o state escrito pelo OpenTofu?
- Remova as duas pastas de ensaio. O único efeito foi representar objetos locais no state; não há recursos AWS nem backend remoto a limpar.

## Referências oficiais

- [Terraform: instalações oficiais](https://developer.hashicorp.com/terraform/install)
- [OpenTofu: instalação standalone e verificação de integridade](https://opentofu.org/docs/intro/install/standalone/)
- [OpenTofu: guia de migração](https://opentofu.org/docs/intro/migration/migration-guide/)
