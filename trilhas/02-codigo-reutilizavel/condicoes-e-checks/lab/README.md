# Lab 02.16 · Condições e checks

[← Aula 02.16](../README.md) · [Camada 02](../../README.md)

## Objetivo e hipótese

O que bloqueia e o que apenas alerta? Antes de executar, faça uma previsão com base na aula e anote o que mudaria sua hipótese.

## Pré-requisitos e impacto

Terraform CLI 1.7 ou mais recente e um terminal. Estes exemplos usam sintaxe de shell POSIX. Sem AWS e sem credenciais de cloud. O exercício opera localmente.

Abra o terminal neste diretório (`lab/`). Arquivos do exercício: [`main.tf`](main.tf).

## Observe e experimente

1. Rode `terraform init` e `terraform plan -var="ambiente=prod"`; verifique a precondition sem aplicar nada.
2. Rode `terraform plan -out=valido.tfplan`; confira que o aviso pela tag ausente não impede gerar o plano.
3. Aplique o plano revisado com `terraform apply valido.tfplan`; o recurso é somente terraform_data local.
4. Rode `terraform plan -var="garantia_esperada=outro"` depois da aplicação. Agora a saída existe no state e a postcondition falha.
5. Para limpar, volte aos defaults e rode `terraform plan -destroy -out=limpeza.tfplan`; confirme o alvo local e execute `terraform apply limpeza.tfplan`. Remova os planos locais.

## Resultado esperado

A precondition e a postcondition exibem diagnósticos de erro em etapas diferentes. O check gera aviso e ainda permite o plano/aplicação local.

Não trate um plan estático como evidência de que a AWS aceitou uma criação. O resultado vem da observação acima.

## Desafio

Passe a tag Equipe e confira que o aviso some. Explique em qual bloco colocaria uma regra que não pode ser apenas aviso.

## Diagnóstico

1. Por que o plan só avalia certas condições quando os valores ficam conhecidos?
2. Por que a postcondition não é rollback?
3. Quando um check é a ferramenta errada?

## Evidência e limpeza

Registre o comando e a diferença observada antes/depois que confirma ou rejeita sua hipótese. Não registre credenciais, conteúdo de state real ou saída sensível.

Sem custos de cloud. A sequência anterior já inclui a limpeza revisada do recurso terraform_data. Confira que não restaram objetos com state list onde o lab aplicou e remova os arquivos de plano gerados. Preserve os arquivos de configuração.

## Referência oficial

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/expressions/custom-conditions)
