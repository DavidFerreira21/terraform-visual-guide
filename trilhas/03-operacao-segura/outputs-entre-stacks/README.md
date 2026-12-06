# Aula 03.15 · Outputs entre stacks: compartilhe só o necessário

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../target/README.md)

> **Objetivo:** Comparar acoplamento por state com uma interface explícita e ler um parâmetro sem dar acesso ao state do produtor.

<img src="assets/infografico.webp" alt="O consumidor precisa do state ou de um único dado?" width="72%">

## 🎯 O problema

`terraform_remote_state` permite usar outputs, mas sua identidade de backend precisa conseguir ler o snapshot que os contém. Isso aumenta o acoplamento e pode expor mais dados que o output desejado.

Uma **stack**, aqui, é uma configuração executada a partir da sua própria raiz e com state independente. O **produtor** entrega um valor; o **consumidor** usa só esse valor. O Parameter Store é o serviço AWS onde o exemplo guarda um nome que a outra configuração pode consultar sem ler todo o state.

## ⚙️ Como funciona

Em AWS, um produtor pode publicar um identificador não sensível em Parameter Store e o consumidor consultar só aquele nome. A identidade consumidora deve ter a permissão mínima para ler o parâmetro. O exercício usa um valor fictício `String`, não é um tutorial para armazenar segredo.

## 🧩 Exemplo interpretado

O produtor publica `payments-demo` em `/terraform-visual-guide/EXEMPLO/service-name`. O consumidor lê o parâmetro por nome. Trocar a configuração interna ou backend do produtor não exige mudança no consumidor enquanto o nome e o significado da saída permanecerem.

## 👀 O que observar

As duas raízes têm states independentes. Compare o contrato (nome estável do parâmetro) com os detalhes do state, que não precisam ser acessíveis ao consumidor.

## 🧪 Aplicação prática

[Lab 03.15](lab/README.md) · Escreva um parâmetro de valor público fictício e prove que a raiz consumidora só depende dele.

## 🔎 Revisão

- Por que só referenciar outputs não limita acesso direto ao snapshot?
- Quem é dono da atualização do parâmetro?
- Como o consumidor deve se comportar se o parâmetro ainda não existir?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/state/remote-state-data)
