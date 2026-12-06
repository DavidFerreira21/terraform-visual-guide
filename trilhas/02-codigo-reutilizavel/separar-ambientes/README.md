# 02.15 · Separar ambientes

[← Aula anterior](../versoes-e-lockfile/README.md) · [Camada 02](../README.md) · [🧪 Lab 02.15](lab/README.md) · [Próxima aula →](../condicoes-e-checks/README.md)

<img src="assets/infografico.webp" alt="Infográfico: Como compartilhar código sem compartilhar state?" width="72%">

## Como compartilhar código sem compartilhar state?

Dev e prod podem consumir a mesma fonte de módulo, mas cada raiz é um ponto de execução, com parâmetros e state próprios. A separação torna explícito qual ambiente está sendo mudado. Em AWS real, separar contas, acesso e backend complementa a estrutura de diretórios.

## Leia o desenho

- **Módulo comum**: Mesma implementação.
- **Raiz dev**: Inputs e state próprios.
- **Raiz prod**: Inputs e state próprios.

### Exemplo interpretado

`terraform -chdir=envs/dev plan` escolhe a raiz dev. Ela pode ter o mesmo endereço interno que prod, mas cada raiz tem seu próprio backend de state. A opção não autoriza usar credenciais de produção.

## O que observar na prática

Os nomes dev e prod do exercício são fictícios e usam somente terraform_data. O backend local por diretório serve para visualizar a fronteira. Um único arquivo remoto de state compartilhado apagaria essa separação.

## Pratique a ideia

[Abra o Lab 02.15](lab/README.md) e compare o resultado com a sua hipótese antes de corrigir os arquivos.

## Revise o conceito

1. Por que os endereços podem ser iguais sem conflito?
2. O que identifica o state remoto de cada ambiente?
3. Diretórios distintos isolam permissões AWS por si só?

## Referências oficiais

- [Terraform Language: referência da aula](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
