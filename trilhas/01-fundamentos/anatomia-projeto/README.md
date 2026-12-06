# 01.02 · Anatomia de um projeto Terraform

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Identificar o diretório raiz, as declarações HCL e os artefatos de execução sem confundi-los.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Anatomia de um projeto Terraform" width="85%">

## 📖 Aula teórica

## Um diretório, uma configuração raiz

Quando você executa Terraform em uma pasta, os arquivos `.tf` no nível daquela pasta compõem uma configuração. Não há ordem de execução por nome de arquivo. Você pode separar variáveis, recursos e outputs para facilitar leitura. Uma subpasta não entra no módulo raiz só por existir: para consumi-la, declare um módulo, ou execute Terraform nela como raiz separada.

| Arquivo ou diretório | Papel |
| --- | --- |
| `main.tf`, `variables.tf`, `outputs.tf` | Convenções para organizar declarações do módulo |
| `versions.tf` | Lugar comum para requisitos de Terraform e providers |
| `.terraform.lock.hcl` | Seleção e checksums de providers para instalação reproduzível |
| `.terraform/` | Cache e dados locais de trabalho produzidos pelo init |
| `terraform.tfstate` | Estado local, quando não foi configurado um backend remoto |

## Exemplo interpretado

```hcl
terraform {
  required_version = ">= 1.10.0"
}
```

Esse bloco impõe um requisito à CLI; não instala outra versão dela. O bloco `required_providers`, quando usado, registra origem e restrições de plugins. Já um bloco `provider` configura **como** usar um plugin, por exemplo a região da AWS.

Versione a declaração e, normalmente, o lockfile do módulo raiz. Não versione o state, o cache nem arquivos com segredos. Um `.tfvars` público pode servir como exemplo se não contiver dados privados.

## 🧪 Aplicação prática

[🧪 Lab 01.02 — Anatomia de um projeto Terraform](lab/README.md)

## ✅ Revisão do aprendizado

- O que decide a fronteira do módulo raiz?
- Dividir main.tf entre três arquivos muda o grafo? Por quê?
- O que o lockfile preserva que o state não preserva?

## 🔗 Referências oficiais

- [Terraform: arquivos e estrutura](https://developer.hashicorp.com/terraform/language/files)

---

[← O que é infraestrutura como código?](../infraestrutura-como-codigo/README.md) · [↑ Camada 01](../README.md) · [Como ler HCL: blocos, argumentos e expressões →](../ler-hcl/README.md)
