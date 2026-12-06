# 02.09 · Consumir um módulo

[← Aula anterior](../blocos-dynamic/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.09](lab/README.md) · [Próxima aula →](../contrato-do-modulo/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como reutilizar um módulo sem abrir a implementação?" width="72%">

## Como reutilizar um módulo sem abrir a implementação?

A configuração no diretório de trabalho é o módulo raiz. Um bloco module invoca um módulo filho por source, passa argumentos e recebe outputs. Duas chamadas ao mesmo código não são o mesmo objeto: os endereços têm o nome de cada chamada.

Imagine um bloco `module "dev"` na raiz com `source = "./app"`. Isso manda carregar os arquivos da pasta `app`. Se o filho declara `variable "ambiente"`, você pode enviar `ambiente = "dev"` na chamada. Se ele declara `output "nome_planejado"`, você pode ler `module.dev.nome_planejado`. Chamar de novo com o rótulo `prod` reutiliza os arquivos, não o mesmo endereço.

## Leia o desenho

- **Raiz**: Declara duas chamadas.
- **Módulo filho**: Mesmo código reutilizado.
- **Outputs**: Um resultado por chamada.

### Exemplo interpretado

`module.dev.nome_planejado` lê o output da chamada dev. A palavra dev é o rótulo dado pela raiz, não o nome da pasta e nem um workspace que muda sozinho.

## O que observar na prática

Um source local é resolvido como caminho. Uma origem publicada também tem decisões de versão e confiança. O consumidor usa os inputs e outputs públicos, não endereços internos como se fossem uma API.

## Pratique a ideia

[Abra o Lab 02.09](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Onde começa o módulo raiz?
2. Por que duas chamadas geram dois endereços?
3. Como o filho expõe um resultado para a raiz?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/syntax)
