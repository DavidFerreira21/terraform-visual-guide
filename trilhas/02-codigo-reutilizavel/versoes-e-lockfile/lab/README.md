# Lab 02.14 · Versões e lockfile

[← Aula 02.14](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Que versão é permitida e que versão foi selecionada? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud; precisa de acesso ao Terraform Registry.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Rode `terraform init` com acesso ao Registry. Abra `.terraform.lock.hcl` e identifique a versão e os hashes do provider random.
2. Troque a constraint por `>= 3.6.3, <= 3.7.2`; execute `terraform init` novamente. Anote qual versão continua selecionada.
3. Rode `terraform init -upgrade` e compare o lockfile. Nenhum recurso será criado.
4. Compare com um módulo: escreva no seu caderno o campo version que usaria em um source Registry e o ref que usaria em um source Git.

## Resultado esperado

Com as versões disponíveis, o init padrão mantém 3.6.3; o upgrade seleciona 3.7.2 dentro da faixa. Não há credenciais nem custos, e o provider pequeno mantém o experimento rápido.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Mude a constraint para algo incompatível com a seleção e leia a orientação do init. Não edite os hashes manualmente.

## Diagnóstico

1. Qual é a diferença entre atualizar a faixa e atualizar a versão selecionada?
2. Por que Git deve versionar o lockfile de um projeto?
3. O lockfile fixa módulos?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. O lab não altera infraestrutura. Remova somente os arquivos temporários criados no exercício, se quiser repetir do zero.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/files/dependency-lock)
