# Lab 04.01 · O mesmo HCL em dois executores

[← Voltar à aula](../README.md) · [↑ Camada 04](../../README.md) · [Próximo lab →](../../migracao-segura/lab/README.md)

**Hipótese:** uma configuração simples, dentro do subconjunto comum, produz a mesma intenção nos dois motores. Isso não prova que uma stack real seja migrável.

**Ambiente:** Bash, Terraform e OpenTofu no PATH. Par verificado no guia: Terraform 1.17.2 e OpenTofu 1.13.11. Confira os binários de cada projeto antes de executar. Nenhuma conta AWS, rede, credencial, provider externo ou recurso cobrável é usado no exercício.

## 1 · Separe as execuções

A partir da pasta deste lab, copie [main.tf](main.tf) pra duas pastas novas. Não copie state, lockfile ou diretório de cache de outras stacks.

```bash
terraform version
tofu version

mkdir estudo-terraform estudo-tofu
cp main.tf estudo-terraform/
cp main.tf estudo-tofu/
```

## 2 · Preveja e confirme

Antes, anote quantos recursos cada plan deve criar e o conteúdo do output. Pare no plan: este exercício não precisa de apply.

```bash
terraform -chdir=estudo-terraform init
terraform -chdir=estudo-terraform plan

tofu -chdir=estudo-tofu init
tofu -chdir=estudo-tofu plan
```

**Evidência:** os dois plans mostram a criação de `terraform_data.intencao` e o output `nome = "pagamentos-sandbox"`. O `id` aparece como desconhecido antes do apply. Compare os efeitos; as saídas de terminal não precisam ser idênticas byte a byte.

## 3 · Desafio e diagnóstico

- Altere o default de `ambiente` só na cópia do OpenTofu. Qual saída muda? Onde essa decisão aparece no plan?
- Se não existir `terraform_data`, o que você conferiria primeiro na versão do CLI?
- Se funcionar com `terraform_data` mas falhar com S3, o que investigaria na origem e na versão do provider?
- Por que o resultado com pastas independentes não prova leitura de state cruzada?

**Limpeza:** você não fez apply e não criou infraestrutura. Remova no gerenciador de arquivos apenas as duas pastas de estudo criadas acima, depois de confirmar seus nomes e conteúdo.

## Referências oficiais

- [Instalação do Terraform](https://developer.hashicorp.com/terraform/install)
- [Binário standalone e verificação do OpenTofu](https://opentofu.org/docs/intro/install/standalone/)
