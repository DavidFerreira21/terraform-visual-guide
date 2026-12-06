# 02.12 · Compor módulos

[← Aula anterior](../criar-modulo/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.12](lab/README.md) · [Próxima aula →](../providers-aliases/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como conectar módulos sem consultas duplicadas?" width="72%">

## Como conectar módulos sem consultas duplicadas?

A raiz é o lugar para conectar responsabilidades. Um módulo publica o ID que criou e a raiz passa esse valor para outro módulo. A segunda unidade depende da saída da primeira, sem precisar localizar o bucket de novo por nome.

## Leia o desenho

- **Módulo A**: Cria bucket e expõe ID.
- **Módulo raiz**: Passa o output como input.
- **Módulo B**: Configura versionamento.

### Exemplo interpretado

`bucket_id = module.bucket.bucket_id` conecta diretamente a configuração de versionamento ao bucket criado. A dependência continua explícita para quem lê a raiz, mesmo sendo inferida pelo Terraform.

## O que observar na prática

Não misture composição com dependência manual ampla. Passar a referência específica permite enxergar de onde vem o dado e que valor ainda será conhecido. Se uma saída mudar, a raiz é onde o consumidor escolhe adaptar o contrato.

## Pratique a ideia

[Abra o Lab 02.12](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Onde deve ficar a composição?
2. Por que a referência é suficiente sem depends_on?
3. O que acontece se o filho A renomear seu output?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
