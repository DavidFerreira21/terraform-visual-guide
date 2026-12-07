# 01.05 · AWS Emulator: Terraform sem uma conta AWS

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Explicar como o mesmo código Terraform pode falar com a AWS real ou com o emulador e confirmar qual ambiente o laboratório está usando.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="O Terraform usa o mesmo HCL e provider AWS. O provider pode chamar o emulador no computador ou as APIs reais na nuvem, com credenciais e state separados." width="72%">

## 📖 Aula teórica

Na [aula de providers](../providers/README.md), você viu que o Terraform não cria um bucket sozinho. O provider AWS traduz o que você escreveu em chamadas à API. Normalmente, essas chamadas vão pra AWS. Mas e se você ainda não tem uma conta ou só quer experimentar sem criar nada na nuvem?

O **AWS Emulator** roda na sua máquina e responde localmente a chamadas compatíveis da API da AWS. Pense no mesmo bloco `aws_s3_bucket`: numa sandbox, ele pode criar um bucket real. No emulador, o Terraform continua executando o mesmo código, mas o bucket existe só no ambiente local. Não é um plano fictício: um `apply` muda o emulador, não sua conta AWS.

## O que muda e o que continua igual

| | Emulador local | AWS real |
| :-- | :-- | :-- |
| Código HCL e provider | Os mesmos | Os mesmos |
| Endpoint, ou seja, o endereço da API | `https://127.0.0.1:9297`, na sua máquina | Endpoint normal da AWS |
| Credenciais | Geradas pelo próprio emulador | Credenciais da sua sandbox, como SSO |
| Objeto criado | Só no emulador | Na conta AWS; pode gerar custo |

Quem muda de endereço é o **provider**. Por isso o guia configura endpoint, certificado e credenciais fora do código do recurso. O terminal do emulador também configura a conta esperada: o HCL continua conferindo se o provider está falando com a conta certa.

## O state pertence ao ambiente

O state é o registro que liga o endereço no HCL ao objeto que o Terraform passou a gerenciar. O bucket local e o bucket real são objetos diferentes. Para experimentar na AWS real depois, saia da sessão local, copie apenas o HCL para uma pasta limpa, prepare a [sandbox AWS](../../../docs/ambiente-aws.md) e revise um novo `plan`. Não reaproveite o state nem os planos locais. Se reiniciar o emulador, os objetos em memória desaparecem; use uma cópia limpa para refazer o lab.

O emulador não cobre todas as chamadas da AWS ou todos os comportamentos de IAM, rede e serviços. Um teste local que passa não é homologação na AWS. Use o modo local nas aulas marcadas na [matriz de validação](../../../docs/matriz-validacao.md).

## 🧪 Aplicação prática

[🧪 Lab 01.05 — Confirme o ambiente antes de rodar Terraform](lab/README.md)

Você vai subir o emulador, verificar a identidade usada pelo AWS CLI e conferir a lista inicial de buckets. A criação com Terraform vem no [Lab 01.08: primeiro ciclo](../primeiro-ciclo/lab/README.md).

## ✅ Revisão do aprendizado

- Quando o mesmo HCL passa do emulador para a sandbox, o que muda antes de qualquer `apply`?
- Por que o AWS CLI mostrar a identidade esperada é melhor do que assumir que você está falando com o ambiente certo?
- Por que copiar o código é correto, mas copiar o state e o plano salvo não?

## 🔗 Referências oficiais

- [AWS Emulator: conceito, instalação e limites](https://docs.aws.amazon.com/emulator/latest/userguide/)
- [Endpoints personalizados no provider AWS](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/guides/custom-service-endpoints)

---

[← Providers e autenticação AWS](../providers/README.md) · [↑ Camada 01](../README.md) · [Resources vs. data sources →](../resources-data-sources/README.md)
