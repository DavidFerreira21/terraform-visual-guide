# 02.14 · Versões e lockfile

[← Aula anterior](../providers-aliases/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.14](lab/README.md) · [Próxima aula →](../separar-ambientes/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Que versão é permitida e que versão foi selecionada?" width="85%">

## Que versão é permitida e que versão foi selecionada?

As constraints descrevem as versões aceitáveis. O lockfile registra a versão de cada provider selecionado e os hashes verificados. O init normal tenta respeitar a seleção já registrada; `init -upgrade` reconsidera as versões dentro das constraints.

## Leia o desenho

- **Constraint**: Faixa permitida.
- **Lockfile**: Versão selecionada e hashes.
- **Módulo remoto**: Versão ou ref no source.

### Exemplo interpretado

Com uma versão já selecionada e ainda permitida, ampliar a faixa não obriga o init normal a mudar o binário. O upgrade tem intenção explícita e deve aparecer numa revisão de diff do lockfile.

## O que observar na prática

O lockfile não fixa versões de módulos remotos. Um módulo do Registry usa o argumento version; um source Git pode usar uma tag ou commit explícito. Alterar um input obrigatório ou remover um output exige tratar a compatibilidade com os consumidores, mesmo que o provider não mude.

## Pratique a ideia

[Abra o Lab 02.14](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que Git deve versionar o lockfile de um projeto?
2. O lockfile fixa módulos?
3. Qual é a diferença entre atualizar a faixa e atualizar a versão selecionada?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/files/dependency-lock)
