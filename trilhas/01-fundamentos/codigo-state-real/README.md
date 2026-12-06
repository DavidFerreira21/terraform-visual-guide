# 01.10 · Código, state e infraestrutura real

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Identificar a mesma entidade em HCL, state e AWS e explicar o propósito de cada representação.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Código, state e infraestrutura real" width="85%">

## 📖 Aula teórica

## Três coisas com papéis diferentes

| Pergunta | Onde olhar |
| --- | --- |
| O que eu quero? | O código HCL, por exemplo um bloco de bucket. |
| Qual objeto corresponde a esse bloco? | O state, que guarda o endereço e o ID. |
| O que existe agora? | A AWS; alguém pode ter alterado o objeto por fora. |

O código declara o que deveria existir. A API do provider informa o que existe agora. O state mantém vínculos e atributos dos objetos gerenciados, inclusive o ID remoto que não cabe prever pelo rótulo HCL. Ele não é uma instrução para mudar a infraestrutura nem deve ser editado manualmente em um fluxo normal.

Em `aws_s3_bucket.aula`, `aula` é o rótulo da configuração. O state associa esse endereço ao nome efetivo retornado em `aws_s3_bucket.aula.id`. A API S3 recebe o nome real, não o endereço Terraform.

```bash
terraform state list
terraform state show aws_s3_bucket.aula
```

Essas consultas mostram o state registrado, não uma inspeção em tempo real. No plan normal, o Terraform costuma atualizar sua visão consultando os objetos; você aprende o que fazer com diferenças externas na aula de drift. Arquivos de state podem conter dados além do que se vê no output: guarde-os como material sensível.

## 🧪 Aplicação prática

[🧪 Lab 01.10 — Código, state e infraestrutura real](lab/README.md)

## ✅ Revisão do aprendizado

- Por que o nome local de um bloco pode ser diferente do ID remoto?
- Que diferença há entre state show e consultar a API AWS?
- O que você perderia se apagasse o state enquanto o bucket continua existindo?

## 🔗 Referências oficiais

- [Terraform: propósito do state](https://developer.hashicorp.com/terraform/language/state/purpose)

---

[← O que o Terraform só sabe depois do apply?](../known-after-apply/README.md) · [↑ Camada 01](../README.md) · [Como funciona a destruição →](../destruicao-segura/README.md)
