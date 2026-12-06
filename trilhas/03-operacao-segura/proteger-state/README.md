# Aula 03.03 · Proteção do state: oculto no terminal não é secreto no arquivo

[⌂ Início](../../../README.md) · [Camada 03](../README.md) · [← Anterior](../locking/README.md) · [Próxima →](../detectar-drift/README.md)

> **Objetivo:** Demonstrar com um valor fictício a diferença entre ocultar dados na interface e evitar a persistência.

<img src="assets/infografico.webp" alt="Por que sensitive não protege o arquivo de state?" width="85%">

## 🎯 O problema

State e plano salvo podem incluir dados suficientes para reconstituir a configuração. Só criptografar o bucket não impede leitura legítima por uma identidade que tem acesso ao objeto.

**Persistir** significa gravar o valor num arquivo ou serviço para uso posterior. Esconder um valor na tela e evitar gravá-lo são medidas diferentes. Dados **efêmeros** duram só durante a operação nos contextos previstos; argumentos **write-only** são entradas que certos recursos aceitam sem guardar o valor no state.

## ⚙️ Como funciona

`sensitive = true` propaga a sensibilidade na saída, mas não retira do state valores persistentes exigidos pela configuração. Controle acesso, criptografia e retenção, e evite expor snapshots no Git ou em artefatos. Valores efêmeros e argumentos write-only têm restrições de contexto e dependem dos recursos suportados; não são um substituto automático para marcar tudo como sensitive.

## 🧩 Exemplo interpretado

Se `var.example` contém a palavra fictícia `EXEMPLO-FICTICIO-DA-TRILHA` e alimenta o input persistente de um recurso, `terraform output` pode exibir apenas `<sensitive>`. A representação serializada ainda tem o valor original. O desafio é validar a presença sem copiar o conteúdo para o relatório.

## 👀 O que observar

Não despeje state real no terminal gravado. Neste lab, procure apenas uma sentinela sabidamente fictícia dentro de um arquivo local descartável.

## 🧪 Aplicação prática

[Lab 03.03](lab/README.md) · Provar a diferença com texto fictício e sem provider externo.

## 🔎 Revisão

- O que sensitive muda na saída do Terraform?
- Um operador com acesso de leitura ao state pode ver um valor marcado?
- Por que um plano salvo merece controles parecidos com os do state?

## 🔗 Referências oficiais

- [Terraform · documentação do mecanismo](https://developer.hashicorp.com/terraform/language/manage-sensitive-data)
