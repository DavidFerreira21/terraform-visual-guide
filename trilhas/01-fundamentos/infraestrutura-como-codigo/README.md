# 01.01 · O que é infraestrutura como código?

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Explicar a diferença entre declarar um resultado e prescrever uma sequência de passos.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="O que é infraestrutura como código?" width="85%">

## 📖 Aula teórica

## Intenção não é procedimento

Um comando de console pode dizer *crie um bucket agora*. Um arquivo Terraform descreve *este bucket deve existir com estas propriedades*. A declaração continua útil depois da primeira execução: você pode revisar a próxima mudança no Git e fazer outro plan para comparar a declaração com o estado observado.

Essa diferença evita que toda alteração vire um roteiro manual exclusivo. Ela não elimina a necessidade de autorização, testes ou conhecimento sobre o recurso. Um código revisável pode declarar uma mudança ruim; revisão e validação continuam importantes.

## Exemplo interpretado

```hcl
resource "aws_s3_bucket" "relatorios" {
  bucket_prefix = "relatorios-"
}
```

A declaração não lista chamadas à API. O tipo indica que o provider AWS gerencia um bucket; o rótulo `relatorios` é o nome desse bloco **no Terraform**. O nome efetivo na AWS é outro dado. O plan descreve ações; só o apply autoriza executá-las.

Um controller Kubernetes pode reconciliar continuamente. Por padrão, o Terraform **não fica rodando em segundo plano**: o próximo plan/apply precisa ser solicitado por alguém ou por uma automação.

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
