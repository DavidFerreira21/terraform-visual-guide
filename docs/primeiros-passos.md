# Primeiros passos

[⌂ Início](../README.md) · [Catálogo completo](catalogo.md)

## Nunca usei Terraform. Por onde começo?

O Terraform lê arquivos que descrevem a infraestrutura desejada, como um bucket (um espaço de armazenamento na AWS). Ele mostra o que precisaria mudar antes de executar. **Você não precisa conhecer Terraform, Kubernetes ou AWS para começar.** Os três primeiros labs são locais e não pedem credenciais nem criam recursos na nuvem.

1. Instale o [Terraform para seu sistema](https://developer.hashicorp.com/terraform/install). Abra um terminal e rode `terraform version`. Use uma versão **1.11 ou posterior** para acompanhar Fundamentos e Operação segura. As comparações com OpenTofu indicam as versões exatas em cada lab.
2. Baixe o repositório em **Code → Download ZIP** no GitHub e extraia a pasta, ou clone com Git:

   ```bash
   git clone https://github.com/DavidFerreira21/terraform-visual-guide.git
   cd terraform-visual-guide
   ```

3. Abra a [aula 01.01: o que é infraestrutura como código?](../trilhas/01-fundamentos/infraestrutura-como-codigo/README.md). Primeiro veja o desenho, depois leia a explicação e só então abra o [primeiro lab](../trilhas/01-fundamentos/infraestrutura-como-codigo/lab/README.md). O roteiro diz em qual pasta rodar cada comando e o que você deve ver.

Se o terminal não reconhecer `terraform`, volte à instalação antes de continuar. Se o Terraform reclamar que não encontrou configuração, confira se você entrou na pasta do lab que contém `main.tf`, não na raiz do repositório.

## Faça as três primeiras aulas sem AWS

| Aula | Antes de seguir, você consegue explicar… |
| --- | --- |
| [01.01 · Infraestrutura como código](../trilhas/01-fundamentos/infraestrutura-como-codigo/README.md) | Por que o primeiro plan propõe criar algo e por que o segundo não precisa mudar nada. |
| [01.02 · Anatomia do projeto](../trilhas/01-fundamentos/anatomia-projeto/README.md) | Por que mover um bloco de arquivo não muda o endereço do recurso. |
| [01.03 · Leitura de HCL](../trilhas/01-fundamentos/ler-hcl/README.md) | Por que `var.ambiente` busca um valor e `"var.ambiente"` é apenas texto. |

Abra uma cópia nova da pasta de cada lab. Não leve o `terraform.tfstate` do lab anterior para ela. Sem sandbox, faça a [Aula 01.05: AWS Emulator](../trilhas/01-fundamentos/aws-emulator/README.md) antes do Lab 01.06. Sem instalar nada além do Terraform, o próximo experimento inteiramente local em Fundamentos é [01.09 · Como ler um plan](../trilhas/01-fundamentos/ler-plan/README.md); leia a teoria das aulas intermediárias e volte às práticas AWS quando tiver acesso.

## Como o curso avança

| Etapa | O que você aprende antes de seguir |
| --- | --- |
| [01 · Fundamentos](../trilhas/01-fundamentos/README.md) | Declarar intenção, ler HCL (a linguagem dos arquivos), prever uma mudança e entender o que o Terraform registra depois dela. |
| [02 · Código reutilizável](../trilhas/02-codigo-reutilizavel/README.md) | Dar valores diferentes ao mesmo código, criar e combinar módulos (conjuntos de configuração) e testar o comportamento que eles prometem. |
| [03 · Operação segura](../trilhas/03-operacao-segura/README.md) | Operar recursos existentes: proteger o state (registro dos vínculos), investigar mudanças externas e refatorar sem recriar por engano. |
| [04 · OpenTofu](../trilhas/04-opentofu/README.md) | Usar o que aprendeu nas camadas anteriores para comparar os dois executores sem presumir compatibilidade. OpenTofu não é pré-requisito. |

A AWS é a referência do curso. A partir de 01.04 há exemplos e exercícios que consultam uma **sandbox**, uma conta separada para testes. Sem sandbox, leia a teoria da 01.04 (autenticação real) e siga os roteiros sinalizados para o emulador. Nos demais, faça as partes locais indicadas e deixe a etapa de AWS real para quando tiver acesso. O primeiro apply com o provider AWS é o 01.08, em sandbox ou no emulador. Os labs 01.11 e 01.12 reutilizam esse mesmo bucket no modo escolhido. Se escolher a AWS real, leia [como preparar a sandbox](ambiente-aws.md) antes da primeira chamada.
