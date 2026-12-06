# 02.14 · Versões e lockfile

[← Aula anterior](../providers-aliases/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.14](lab/README.md) · [Próxima aula →](../separar-ambientes/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Que versão é permitida e que versão foi selecionada?" width="72%">

## Que versão é permitida e que versão foi selecionada?

Na [aula de providers](../../01-fundamentos/providers/README.md), você viu o plugin que traduz a configuração em chamadas à AWS. Um projeto precisa dizer **quais versões aceita** e lembrar **qual instalou**. São duas coisas diferentes:

| Termo | O que significa | Onde olhar |
| --- | --- | --- |
| **Constraint** (restrição) | A regra que diz quais versões são permitidas. Por exemplo, `~> 5.0` aceita a série 5 a partir de 5.0, mas não a 6.0. | `version` em `required_providers`, no HCL. |
| **Lockfile** (arquivo de seleção) | A versão exata que o Terraform escolheu para cada provider e os **hashes**, impressões digitais usadas para verificar os pacotes. | `.terraform.lock.hcl`, gerado pelo Terraform. |
| **Módulo remoto** | Um conjunto de arquivos reutilizados de outra origem. Também pode ter versão, mas o lockfile não a fixa. | Na chamada `module`. |

O `required_version` visto em Fundamentos é outro requisito: fala da **CLI** (o programa `terraform`), não do provider. Não confunda também o **lockfile de dependências** com o **lock de state**, que coordena execuções concorrentes na [camada 03](../../03-operacao-segura/locking/README.md).

## Acompanhe o mesmo exemplo em dois comandos

No desenho, `hashicorp/aws` tem a restrição `~> 5.0`, e o projeto já registrou `5.20.0`. Suponha que `5.21.0` esteja disponível e seja a versão compatível mais nova nesse exemplo:

1. **`terraform init`** prepara o diretório. Como `5.20.0` já está no lockfile e ainda é permitida, ele usa essa seleção. Se não houver seleção registrada, ele faz uma escolha compatível e a registra.
2. **`terraform init -upgrade`** pede nova seleção de dependências. Para o provider, ignora a seleção anterior e busca a versão mais nova permitida, `5.21.0` no exemplo, atualizando o lockfile. Também reconsidera módulos instalados que possam ser atualizados.
3. **Depois de atualizar**, confira a diferença no `.terraform.lock.hcl` e revise um plan. Esses comandos de init preparam dependências; não aplicam mudanças à infraestrutura nem atualizam a própria CLI.

Se a seleção antiga não satisfizer mais a restrição, não edite o lockfile à mão. Leia o erro, confirme a faixa pretendida e rode o upgrade deliberadamente. Em geral, envie o lockfile do projeto ao Git para que outras execuções usem a mesma seleção do provider.

## E a versão do módulo?

- **Registry:** numa chamada `module` com origem no Registry, `version = "2.1.0"` fixa uma versão publicada do módulo.
- **Git:** fixe no próprio `source` com `?ref=v2.1.0` (tag) ou com o hash de um commit. Não use o argumento `version` para uma origem Git.

Versionar a origem não garante compatibilidade: remover um output ou tornar uma entrada obrigatória pode exigir alterações nos consumidores. No lab, use o provider pequeno `hashicorp/random` para ver a diferença entre a faixa e a seleção, sem AWS.

## Pratique a ideia

[Abra o Lab 02.14](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que Git deve versionar o lockfile de um projeto?
2. O lockfile fixa módulos?
3. Qual é a diferença entre atualizar a faixa e atualizar a versão selecionada?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/files/dependency-lock)
