# 01.12 · Como funciona a destruição

[⌂ Início](../../../README.md) · [↑ Camada 01](../README.md)

> **Ao concluir esta aula, você será capaz de:** Revisar a remoção de uma raiz isolada e confirmar que somente os recursos de laboratório foram excluídos.

## 🎨 Infográfico

<img src="assets/infografico.webp" alt="Como funciona a destruição" width="72%">

## 📖 Aula teórica

Você vai limpar o bucket do [primeiro ciclo com AWS](../primeiro-ciclo/lab/README.md), não toda a conta. Antes de destruir, identifique **qual conjunto de recursos** o Terraform está gerenciando naquela pasta e state. Se aparecer algo fora do exercício, não aplique.

## Destroy é um modo de planejamento

`terraform plan -destroy` propõe remover os objetos gerenciados por aquela configuração e state. `terraform destroy` gera um plano de destruição e pede confirmação por padrão. Se você salvar um plano de destruição e chamar `terraform apply arquivo.tfplan`, estará executando **aquele** plano; não existe uma segunda tela de confirmação.

As dependências também importam na remoção. Em geral, um dependente sai antes do objeto do qual depende. O provider pode implementar particularidades para o objeto, e a API pode recusar excluir um bucket que ainda contém objetos ou versões. Não ative remoção forçada sem entender o que será perdido.

State vazio não significa, por si só, ambiente vazio. Confira o ID remoto e valide a conclusão também na AWS. Um comando de state que apenas remove o vínculo não é uma alternativa à destruição.

## 🧪 Aplicação prática

[🧪 Lab 01.12 — Como funciona a destruição](lab/README.md)

## ✅ Revisão do aprendizado

- Em que ponto está o último controle quando você usa um plano salvo?
- Por que um bucket não vazio pode recusar a exclusão, mesmo com plan válido?
- Por que state list vazio e um erro de acesso no S3 não comprovam tudo sozinhos?

## 🔗 Referências oficiais

- [Terraform: comando destroy](https://developer.hashicorp.com/terraform/cli/commands/destroy)

---

[← Código, state e infraestrutura real](../codigo-state-real/README.md) · [↑ Camada 01](../README.md)
