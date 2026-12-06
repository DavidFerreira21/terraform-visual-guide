# 01.01 · O que é infraestrutura como código?

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Explicar a diferença entre declarar um resultado e prescrever uma sequência de passos.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="O que é infraestrutura como código?" width="85%">

## 📖 Aula teórica

## O que é IaC?

Infraestrutura como código, ou **IaC** (*Infrastructure as Code*), é guardar em arquivos a descrição de recursos como redes, servidores e armazenamento. Você pode revisar a mudança antes de executá-la e manter um histórico. **Terraform** é uma ferramenta de IaC: ele lê essa descrição e conversa com o serviço que oferece os recursos.

Imagine pedir que um espaço para relatórios sempre exista. No console, você entra na tela e clica para criá-lo. No código, você registra o resultado desejado. O Terraform calcula o que falta: **plan** é a proposta, **apply** é a execução e **state** é o registro que liga o que foi declarado ao que é gerenciado. A [aula de state](../codigo-state-real/README.md) volta a essa distinção depois do primeiro ciclo.

## Intenção não é procedimento

Uma operação no console da AWS pode dizer *crie um bucket agora* (bucket é um contêiner de arquivos no S3, o serviço de armazenamento de objetos da AWS). Um arquivo Terraform descreve *este bucket deve existir com estas propriedades*. A declaração continua útil depois da primeira execução: você pode revisar a próxima mudança no Git e fazer outro plan para comparar a declaração com o estado observado.

Essa diferença evita que toda alteração vire um roteiro manual exclusivo. Ela não elimina a necessidade de autorização, testes ou conhecimento sobre o recurso. Um código revisável pode declarar uma mudança ruim; revisão e validação continuam importantes.

## Exemplo interpretado

```hcl
resource "aws_s3_bucket" "relatorios" {
  bucket_prefix = "relatorios-"
}
```

A declaração não lista chamadas à API. O tipo indica que o provider AWS gerencia um bucket; o rótulo `relatorios` é o nome desse bloco **no Terraform**. O nome efetivo na AWS é outro dado. O plan descreve ações; só o apply autoriza executá-las.

Por padrão, o Terraform **não fica rodando em segundo plano**. Se alguém alterar algo na AWS depois, o Terraform só vai observar a diferença quando uma pessoa ou uma automação voltar a executar o fluxo.

## 🧪 Aplicação prática

[🧪 Lab 01.01 — O que é infraestrutura como código?](lab/README.md)

## ✅ Revisão do aprendizado

- O que muda entre declarar o resultado e prescrever a operação?
- O que uma revisão no Git consegue validar antes do apply?
- Por que o Terraform não corrige sozinho uma alteração feita depois do apply?

## 🔗 Referências oficiais

- [Terraform: introdução](https://developer.hashicorp.com/terraform/intro)

---

[↑ Camada 01](../README.md) · [Anatomia de um projeto Terraform →](../anatomia-projeto/README.md)
