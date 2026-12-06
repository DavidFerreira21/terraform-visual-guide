# Aula 03.11 · Removed: deixar de gerenciar sem destruir

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../ignore-changes/README.md) · [Próxima →](../falha-apply/README.md)

> **Objetivo:** Retirar um objeto do state de origem explicitamente sem destruí-lo; depois reanexá-lo para a limpeza.

<img src="assets/infografico.webp" alt="O que sai quando o recurso sai da gestão?" width="72%">

## 🎯 O problema

Na transferência entre times ou states, apagar o bloco resource costuma propor destruição. A intenção é remover a responsabilidade, não o objeto.

## ⚙️ Como funciona

`removed` com `destroy = false` registra essa intenção no código. Aplique o plano depois de conferir o endereço e a mensagem de que o objeto deixará de ser gerenciado sem ser destruído. Nunca deixe o objeto sem um dono claro ou registrado, e não mantenha dois states controlando o mesmo objeto.

## 🧩 Exemplo interpretado

`from = aws_s3_bucket.lab` identifica o vínculo a retirar. Com `destroy = false`, o objeto permanece acessível no S3 mesmo sem aparecer em `terraform state list`. Um plano de criação futuro só ocorreria se o código voltasse a declarar o bucket sem associar novamente o ID.

## 👀 O que observar

Cheque prova fora do state antes e depois: neste exercício, um bucket vazio criado só para o lab pode ser observado pelo console AWS.

## 🧪 Aplicação prática

[Lab 03.11](lab/README.md) · Retire o vínculo ao bucket e confirme no console que ele ainda existe.

## 🔎 Revisão

- Qual é a diferença entre excluir um objeto e retirar seu endereço do state?
- Como você comprova que o objeto não foi apagado?
- Quando o novo state deveria importar o recurso?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/block/removed)
