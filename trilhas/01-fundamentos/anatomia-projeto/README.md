# 01.02 · Anatomia de um projeto Terraform

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Identificar o diretório raiz, as declarações HCL e os artefatos de execução sem confundi-los.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Anatomia de um projeto Terraform" width="72%">

## 📖 Aula teórica

## Um diretório, uma configuração raiz

Quando você executa Terraform em uma pasta, os arquivos `.tf` no nível daquela pasta compõem uma configuração. Não há ordem de execução por nome de arquivo. Você pode separar variáveis, recursos e outputs para facilitar leitura. Uma subpasta não entra no módulo raiz só por existir: para consumi-la, declare um módulo, ou execute Terraform nela como raiz separada.

**Módulo raiz** é o conjunto de arquivos `.tf` da pasta em que você roda o Terraform. Um **módulo filho** é outro conjunto de arquivos chamado pela raiz, que vamos usar na [camada 02](../../02-codigo-reutilizavel/consumir-modulo/README.md). Um **provider** é o complemento que sabe conversar com um serviço como a AWS; `init` é o comando que prepara a pasta e instala dependências. **Backend** é onde e como o Terraform guarda o state; para começar, pense só no arquivo local.

| Arquivo ou diretório | Papel |
| --- | --- |
| `main.tf`, `variables.tf`, `outputs.tf` | Convenções para organizar declarações do módulo |
| `versions.tf` | Lugar comum para requisitos de Terraform e providers |
| `.terraform.lock.hcl` | Versões escolhidas dos plugins e hashes, usados para verificar os pacotes |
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
