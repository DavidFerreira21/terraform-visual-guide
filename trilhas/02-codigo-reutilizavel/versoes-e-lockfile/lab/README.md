# Lab 02.14 · Versões e lockfile

[← Aula 02.14](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

Que versão é permitida e que versão foi selecionada? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud; precisa de acesso ao Terraform Registry.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Abra [main.tf](main.tf). A regra `version = "= 3.6.3"` diz “aceite só a versão 3.6.3 do provider random”. Rode `terraform init` para instalar. No arquivo `.terraform.lock.hcl`, procure o bloco `registry.terraform.io/hashicorp/random`, o campo `version` e a lista `hashes`. Se o editor ocultar arquivos que começam com ponto, ative a exibição de arquivos ocultos.
2. Em `main.tf`, troque **apenas** a regra por `version = ">= 3.6.3, <= 3.7.2"`. Rode `terraform init` de novo e leia o campo `version` do lockfile. A faixa mudou, mas a seleção antiga continua válida.
3. Rode `terraform init -upgrade` e veja o mesmo campo mudar. O comando busca outra versão dentro da regra; não atualiza o executável Terraform. Compare também os hashes antes e depois, sem editá-los.
4. Abra [o exemplo de módulos na aula](../README.md#e-a-versão-do-módulo). Identifique em que arquivo você fixaria uma versão do Registry e onde colocaria uma referência Git. Nenhuma delas entra no lockfile dos providers.

## Resultado esperado

| Momento | Regra no código | Versão no lockfile |
| --- | --- | --- |
| Primeiro `init` | Só 3.6.3 | 3.6.3 |
| `init` após ampliar a regra | De 3.6.3 a 3.7.2 | Ainda 3.6.3 |
| `init -upgrade` | Mesma faixa | 3.7.2, com as versões do exemplo disponíveis |

Se o Registry não estiver acessível, o init pode falhar antes da escolha. Isso é um problema de acesso à dependência, não uma evidência sobre a seleção da versão. Não é preciso rodar plan nem apply neste lab.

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
