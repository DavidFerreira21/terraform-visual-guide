# 01.04 · Providers e autenticação AWS

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Identificar qual plugin está em uso e confirmar, sem criar recursos, qual identidade chega à AWS.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Providers e autenticação AWS" width="85%">

## 📖 Aula teórica

## O Terraform não conhece toda API

A CLI coordena a configuração, as dependências e o state. Um provider é o plugin que implementa tipos de recursos e consultas de uma API. Assim, o mesmo ciclo de comandos serve para AWS e Kubernetes, embora os tipos declarados e as permissões sejam diferentes.

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

`required_providers` diz qual plugin instalar. O bloco `provider` configura seu uso. Uma credencial válida identifica o operador; o IAM e as políticas determinam o que ele pode fazer. Autenticação bem-sucedida não implica acesso para criar um bucket.

Leia `hashicorp/aws` como a origem do plugin no **Registry**, o catálogo de dependências. `version` restringe quais versões desse plugin podem ser instaladas; não escolhe a região nem a conta. Na [aula de versões e lockfile](../../02-codigo-reutilizavel/versoes-e-lockfile/README.md), você vai ver de onde vem a versão efetivamente escolhida.

**Autenticar** responde “quem está pedindo?”; **autorizar** responde “essa identidade pode fazer isso?”. O IAM é o serviço que controla identidades e permissões na AWS.

## Configure acesso sem gravar segredo no código

Use um perfil de sandbox com credencial de sessão já configurada (por exemplo, IAM Identity Center). Confira `aws sts get-caller-identity` e o ID da conta antes de sair de leitura. O provider pode recusar contas inesperadas com `allowed_account_ids`. Não copie chaves, tokens nem arquivos de credenciais para o Git ou state.

## 🧪 Aplicação prática

[🧪 Lab 01.04 — Providers e autenticação AWS](lab/README.md)

## ✅ Revisão do aprendizado

- Qual a diferença entre origem do plugin, região e conta autenticada?
- Por que init pode funcionar e o plan falhar com acesso negado?
- Como detectar uma sessão ativa na conta errada antes de modificar recursos?

## 🔗 Referências oficiais

- [Provider AWS: referência oficial](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

---

[← Como ler HCL: blocos, argumentos e expressões](../ler-hcl/README.md) · [↑ Camada 01](../README.md) · [Resources vs. data sources →](../resources-data-sources/README.md)
