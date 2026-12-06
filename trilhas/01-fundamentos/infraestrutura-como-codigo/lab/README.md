# 🧪 Lab 01.01 · O que é infraestrutura como código?

[↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.02 →](../../anatomia-projeto/lab/README.md)

## O que você vai provar

Você vai declarar um valor, ver o Terraform propor uma mudança, executá-la e confirmar que não precisa criar tudo de novo. O exercício usa `terraform_data`, um recurso embutido no Terraform que guarda valores neste exemplo. **Não usa AWS, não cria servidor e não tem custo de nuvem.**

## 1 · Abra a pasta certa

[Baixe o guia e instale o Terraform](../../../../docs/primeiros-passos.md) se ainda não fez isso. No repositório baixado, abra o terminal nesta pasta, que contém [main.tf](main.tf). Se estiver na raiz do repositório, você pode entrar nela assim:

```bash
cd trilhas/01-fundamentos/infraestrutura-como-codigo/lab
```

Use uma cópia nova do lab. Abra `main.tf` no editor e troque somente `Environment = "dev"` por `Environment = "sandbox"`. O endereço do recurso continua `terraform_data.intencao`: ele junta o tipo `terraform_data` ao nome local `intencao`.

## 2 · Prepare e veja a proposta

```bash
terraform init
terraform plan
```

`init` prepara esta pasta. `plan` só mostra a proposta: procure `terraform_data.intencao`, o sinal `+` de criação e `Plan: 1 to add, 0 to change, 0 to destroy.` Você deve ver `Environment = "sandbox"`. Se aparecer outro endereço ou uma destruição, pare e confira a pasta.

## 3 · Aplique e repita o plan

```bash
terraform apply
```

Esse comando calcula o plano novamente e pede confirmação. Leia a proposta da tela; digite `yes` **só se** a única ação ainda for criar `terraform_data.intencao`. Em seguida:

```bash
terraform plan
```

Procure `No changes`: o código e o registro local já concordam. O arquivo `terraform.tfstate` guarda o vínculo com o recurso que acabou de ser aplicado.

## 4 · Mude a intenção, não o recurso

Mude `Owner` de `"plataforma"` para `"estudo"` e rode `terraform plan` de novo, sem aplicar. Procure a mudança em `Owner` e um `~`, que significa alteração. Comparar o novo plano com `No changes` é a prova de que editar o arquivo mudou a intenção, não o recurso já registrado.

## Limpeza

Confirme que está na cópia local deste lab. Rode `terraform destroy`, leia o plano que ele mostra e digite `yes` só se listar exclusivamente `terraform_data.intencao`. Na próxima aula você vai descobrir o que cada arquivo da pasta representa.

- [Terraform: introdução](https://developer.hashicorp.com/terraform/intro)
