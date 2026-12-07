# 01.08 · Primeiro ciclo: init, fmt, validate, plan e apply

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Produzir, revisar e aplicar um plano de criação simples em uma conta de sandbox.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Primeiro ciclo: init, fmt, validate, plan e apply" width="72%">

## 📖 Aula teórica

## Da edição à ação

Você já fez um ciclo local no [primeiro lab](../infraestrutura-como-codigo/lab/README.md). Agora vai repetir com AWS. No lab você confirma a conta, informa os valores exigidos e confere os endereços antes de aplicar.

`init` prepara o diretório e o provider. `fmt` cuida de formato. `validate` verifica a consistência da configuração. `plan` calcula ações comparando declaração e estado observado. `apply` executa ações e atualiza o state conforme o resultado; não é um substituto da revisão.

```bash
terraform init
terraform fmt
terraform validate
terraform plan -out=lab.tfplan
terraform show lab.tfplan
terraform apply lab.tfplan
```

Aplicar um arquivo de plano salvo executa aquela proposta sem pedir confirmação interativa. **Use o arquivo só depois de conferir conta, região, endereços e ações**. O arquivo pode conter dados sensíveis e não deve ir para o Git.

**Por que salvar?** Sem `-out`, `plan` é uma prévia para leitura e um `terraform apply` posterior calcula outra proposta. Com `-out=lab.tfplan`, você nomeia um arquivo de plano e usa `terraform show lab.tfplan` para inspecionar esse arquivo. Se código, state ou contexto mudarem, gere e revise outro plano.

## Onde entra a pipeline?

Uma esteira pode chamar os mesmos comandos: validação e plan na revisão, apply após uma decisão. Aqui o aluno continua fazendo cada etapa manualmente, porque a esteira não altera o significado do plan nem torna um apply arriscado seguro.

## 🧪 Aplicação prática

[🧪 Lab 01.08 — Primeiro ciclo: init, fmt, validate, plan e apply](lab/README.md)

## ✅ Revisão do aprendizado

- O que validate verifica que um apply ainda pode encontrar de errado na prática?
- Por que revisar o plano salvo antes de aplicá-lo tem importância extra?
- Quando você deve gerar um plano novo em vez de usar o arquivo antigo?

## 🔗 Referências oficiais

- [Terraform: fluxo principal](https://developer.hashicorp.com/terraform/intro/core-workflow)

---

[← Referências entre recursos e grafo](../referencias-grafo/README.md) · [↑ Camada 01](../README.md) · [Como ler um plan →](../ler-plan/README.md)
