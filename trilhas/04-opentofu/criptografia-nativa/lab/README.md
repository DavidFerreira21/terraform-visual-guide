# Lab 04.03 · Cifrar arquivos locais e validar a leitura

[← Anterior](../../migracao-segura/lab/README.md) · [↑ Aula](../README.md) · [Próximo lab →](../../sources-e-avaliacao-antecipada/lab/README.md)

**Hipótese:** o OpenTofu consegue ler o state antigo pela política temporária, grava o state no formato novo e exige a chave correta para lê-lo.

**Ambiente:** Bash, OpenTofu 1.13.11 e OpenSSL; nenhum backend remoto, serviço pago ou segredo real. Copie só os arquivos citados para um diretório novo. Não use um state de verdade. Os arquivos `.example` não fazem parte da configuração até que você copie um deles como `encryption.tf`.

## 1 · Crie a linha de base local

```bash
umask 077
mkdir ensaio-local
cp main.tf encryption.tf.example estavel.tf.example ensaio-local/
cd ensaio-local

tofu init
tofu plan -out=base.tfplan
tofu show -no-color base.tfplan
```

O plano cria somente `terraform_data.demonstracao`, sem alterar a AWS. Depois de conferir, observe o state em texto claro:

```bash
tofu apply base.tfplan
grep -q TVG-MARCADOR terraform.tfstate && echo 'Marcador no state original'
```

## 2 · Autorize a leitura antiga e grave no formato novo

Execute no mesmo shell Bash. O gerador produz uma frase-secreta descartável; ela não aparece no comando histórico nem é gravada no HCL. Não habilite `set -x`, não imprima o ambiente e não use essa configuração como gestão de chaves de produção.

```bash
export TF_VAR_lab_passphrase="$(openssl rand -hex 24)"
cp encryption.tf.example encryption.tf
tofu init
tofu plan -out=cifrado.tfplan
tofu show -no-color cifrado.tfplan
```

Espere `No changes` no conteúdo do plano: não queremos nenhuma mudança no recurso local. A operação seguinte regrava a representação do state. Confirme primeiro que o plano é o salvo pelo OpenTofu no passo atual.

```bash
tofu apply cifrado.tfplan
if grep -aq TVG-MARCADOR terraform.tfstate; then
  echo 'Ainda há texto claro no state: investigue antes de seguir'
else
  echo 'Marcador ausente do arquivo gravado'
fi
```

A ausência do marcador é só um indício; a evidência também inclui a leitura autorizada e a falha com outra chave.

## 3 · Remova o fallback e verifique a chave

```bash
cp estavel.tf.example encryption.tf
tofu state list
tofu show -no-color cifrado.tfplan
TF_VAR_lab_passphrase="$(openssl rand -hex 24)" tofu state list
```

**Evidência:** com a chave correta, a lista contém `terraform_data.demonstracao` e o plan salvo pode ser aberto. Com outra chave, a última operação falha na decifragem. A atribuição na última linha vale só para esse comando; não substitui a chave do shell.

## Diagnóstico, desafio e limpeza

- Se retirar o fallback **antes** do primeiro apply, por que a leitura do state original falha?
- Qual dos artefatos locais pode continuar em texto claro mesmo depois do sucesso? Examine o plano original e os backups sem publicá-los.
- Explique como testaria uma rotação de chave preservando o método antigo para leitura. Não simule reversão em state real.
- O recurso é local e fictício. Depois das verificações, saia da pasta, remova **apenas** `ensaio-local` e execute `unset TF_VAR_lab_passphrase`. Não envie nenhum state ou plan para o Git.

## Referência oficial

- [OpenTofu: primeira configuração, rotação e reversão](https://opentofu.org/docs/v1.13/language/state/encryption/)
