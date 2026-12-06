# 01.08 · Como ler um plan

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Explicar as ações de um plan antes de decidir se autoriza a execução.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Como ler um plan" width="85%">

## 📖 Aula teórica

## Comece pela ação, termine pela causa

O resumo final não diz **o que** vai sair. Leia o endereço, a ação e os argumentos afetados. `+` é criação, `~` é atualização no lugar e `-` é remoção. Uma substituição combina criar e remover: `-/+` significa remover antes de criar; `+/-` indica a ordem inversa. Dependendo do caso, uma alteração pode interromper clientes ou trocar identificadores.

```text
# terraform_data.exemplo must be replaced
-/+ resource "terraform_data" "exemplo" {
    ~ triggers_replace = "dev" -> "sandbox"
}
Plan: 1 to add, 0 to change, 1 to destroy.
```

Aqui o cabeçalho *must be replaced* e a mudança em `triggers_replace` mostram a intenção. Alguns providers também destacam um argumento com `forces replacement`; não confunda a mera mudança de uma tag com um gatilho de substituição. Se o plan mostrar `known after apply`, trate como informação ainda desconhecida, não como erro. Essa diferença é a próxima aula.

Se o resultado não combinar com a intenção, não aplique: confira sua raiz, a conta e as mudanças de configuração. Gere um plano novo depois de alterar o código.

### Como ler o terminal do infográfico

1. **`Refreshing state...`**: o Terraform consulta a situação atual do recurso gerenciado para planejar com dados recentes. Essa leitura não executa as mudanças propostas.
2. **Endereço e ação**: procure `terraform_data.exemplo`, `must be replaced` e o campo alterado. Aqui `triggers_replace` é um argumento desse recurso local que força a substituição quando muda.
3. **Resumo e outputs**: a criação e a destruição do resumo podem ser o mesmo recurso. `Changes to Outputs` lista mudanças nos valores que o código expõe, como o nome do ambiente; não é uma segunda lista de recursos.

## 🧪 Aplicação prática

[🧪 Lab 01.08 — Como ler um plan](lab/README.md)

## ✅ Revisão do aprendizado

- Uma adição e uma destruição no resumo representam sempre dois recursos diferentes?
- Onde provar qual atributo motivou uma substituição?
- Em qual ordem a substituição +/− acontece?

## 🔗 Referências oficiais

- [Terraform: comando plan](https://developer.hashicorp.com/terraform/cli/commands/plan)

---

[← Primeiro ciclo: init, fmt, validate, plan e apply](../primeiro-ciclo/README.md) · [↑ Camada 01](../README.md) · [O que o Terraform só sabe depois do apply? →](../known-after-apply/README.md)
