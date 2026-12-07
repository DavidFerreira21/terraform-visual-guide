# 🧪 Lab 01.06 · Referências entre recursos e grafo

[← Lab 01.05](../../resources-data-sources/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.07 →](../../primeiro-ciclo/lab/README.md)

## Objetivo e hipótese

Gere dois grafos no Terraform. A ordem lógica deve mudar quando você troca um nome literal pela referência ao bucket. Não execute apply.

**Ambiente:** Terraform, acesso para baixar o provider, Graphviz opcional para visualizar. O passo de plan requer credenciais AWS de sandbox verificadas e as variáveis de perfil/conta. Só o grafo pode ser inspecionado sem conta; o lab não cria recursos.

**Modo sem conta AWS:** abra uma cópia limpa deste lab na sessão do [AWS Emulator](../../../../docs/aws-emulator.md). O script já configura o endpoint e a conta esperada; não defina perfil real. Aqui também é só `plan`: não rode `apply`.

## Experimento

1. Leia [main.tf](main.tf). Rode `terraform init` e `terraform graph > antes.dot`. Procure o vínculo entre `aws_s3_bucket_versioning.aula` e `aws_s3_bucket.aula` no DOT. Mesmo com provider comum, a dependência direta deve faltar.
2. Substitua o literal `"exemplo-nao-aplicar"` pela referência `aws_s3_bucket.aula.id`. Rode `terraform graph > depois.dot` e compare os dois arquivos. Opcional: `dot -Tsvg depois.dot -o depois.svg`.
3. Na sandbox ou no emulador, rode `terraform plan` só **depois** da correção. Confira que os dois recursos estão no plan e o ID ainda pode aparecer como desconhecido. Não aplique.
4. Mova o bloco do bucket para depois do versionamento e gere o grafo de novo. O vínculo permanece.

## Evidência e diagnóstico

- [ ] O grafo modificado liga versionamento a bucket, sem `depends_on`.
- Por que o DOT pode desenhar uma seta do dependente para a dependência, em vez da ordem visual de criação?
- Se a referência der erro de objeto não declarado, o endereço bate com o rótulo do outro bloco?
- Se o grafo não tiver vínculo, ficou um nome literal em vez da expressão?

## Limpeza

Nenhuma alteração AWS. Apague os DOT/SVG temporários se não quiser guardar a evidência.

## 🔗 Referência

- [Terraform: comando graph](https://developer.hashicorp.com/terraform/cli/commands/graph)
