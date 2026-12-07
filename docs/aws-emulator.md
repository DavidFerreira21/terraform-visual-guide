# AWS Emulator: experimente APIs da AWS sem uma conta

[⌂ Início](../README.md) · [Guia dos labs](labs.md) · [AWS real](ambiente-aws.md)

**Pergunta:** como praticar um `apply` de um recurso AWS sem provisionar na nuvem?

<img src="../assets/aws-emulator.svg" width="590" alt="O mesmo HCL passa pelo Terraform e pelo provider AWS. O provider pode chamar o emulador local ou as APIs reais, com state separado." />

O AWS Emulator roda na sua máquina e responde a algumas das mesmas chamadas que a AWS recebe. Você ainda usa o provider AWS e escreve blocos como `aws_s3_bucket`. O bucket no modo local existe só no emulador. Esta opção não pede conta, SSO ou chaves reais e não provisiona recursos cobrados na AWS.

## 1. Prepare o ambiente local

Você precisa de Terraform, AWS CLI v2, Bash e curl. As versões de referência do teste são Terraform 1.17.2, provider AWS 5.100.0 e AWS Emulator 1.0.1109. Use Linux ou WSL com essas ferramentas instaladas **dentro** do ambiente Linux. Instale o emulador pelo [guia oficial da AWS](https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-linux.html). No macOS ou Windows sem WSL, a AWS oferece [Docker](https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-docker.html); as instruções e evidências desta trilha são para Linux.

Em um terminal dedicado, inicie o emulador na porta padrão:

```bash
aws-emulator -v
aws-emulator --telemetry off
```

Deixe esse terminal aberto. Se encerrar ou reiniciar o emulador, os recursos em memória desaparecem, mas o Terraform ainda pode ter o registro deles no state. Nesse caso, recomece em outra cópia limpa.

## 2. Abra um terminal separado para o lab

Na raiz do clone, em **outro terminal**, abra a sessão:

```bash
bash scripts/aws-emulator-shell.sh
aws sts get-caller-identity
```

O script confere a saúde do endpoint local antes de abrir a sessão. Ele usa o certificado, a configuração e as credenciais que o próprio emulador gerou e não herda o perfil AWS do terminal original. O `AWS_ENDPOINT_URL` aponta tanto o AWS CLI quanto o provider para `https://127.0.0.1:9297`. O script também preenche `TF_VAR_sandbox_account_id` com a conta devolvida pelo emulador: o mesmo HCL continua verificando se o provider fala com a conta esperada.

Faça uma cópia nova da pasta do [Lab 01.07](../trilhas/01-fundamentos/primeiro-ciclo/lab/README.md), sem state anterior, e entre nela pelo terminal com o prefixo `(tvg-emulador)`. Siga o roteiro a partir do passo 2. O primeiro `terraform init` ainda precisa baixar o provider do Registry, a menos que ele já esteja disponível por um espelho adequado. Crie, confira e destrua no mesmo modo. Se for continuar, [01.10](../trilhas/01-fundamentos/codigo-state-real/lab/README.md) e [01.11](../trilhas/01-fundamentos/destruicao-segura/lab/README.md) reutilizam a cópia e a instância do emulador.

## 3. Se quiser praticar na AWS real

Digite `exit` para sair da sessão de emulação. Em outro terminal, faça **outra cópia limpa** do mesmo HCL, sem levar o state, a pasta `.terraform` nem os planos salvos. Aí siga o [guia de sandbox](ambiente-aws.md), defina a conta esperada e revise um novo `plan` antes de aplicar. Não é necessário mudar os blocos dos recursos. Não reaproveite um plano ou state de um ambiente no outro.

## O que isso prova, e o que não prova

As evidências do guia valem para os recursos, operações e versões registrados na [matriz](matriz-validacao.md). Não suponha que todo módulo, serviço, integração ou regra de IAM se comporte igual na AWS real. Por exemplo, há [diferenças documentadas no S3 Control](https://docs.aws.amazon.com/emulator/latest/userguide/point-sdk-to-emulator.html); um provider mais novo pode enviar chamadas que o anterior não fazia. O lab usa a série 5.100 do provider que já estava no guia. Não atualize o provider durante o lab só para tentar contornar um erro. Confira a [cobertura e fidelidade](https://docs.aws.amazon.com/emulator/latest/userguide/fidelity.html).

## Como os labs foram revisados

A opção local entra onde enxergar o objeto pela API ajuda a entender o Terraform, sem criar uma etapa de instalação desnecessária para quem está começando. A numeração e os labs existentes foram preservados.

| Decisão | Aulas |
| :-- | :-- |
| Identidade e grafo em plan; depois, criar, inspecionar e destruir o mesmo objeto | 01.05–01.07, 01.10–01.11 |
| Continuam locais sem emulador; o foco é HCL, endereços, linguagem ou o executor | 01.01–01.03, 01.08–01.09, 02.01–02.07, 02.09, 02.14–02.17, 03.03, 03.07–03.09, 03.12, 03.14, 04.01–04.07 |
| Continuam com sandbox: autenticação ou backends AWS reais fazem parte do que a aula ensina | 01.04, 03.01–03.02, 03.13, 03.15 |
| Candidatas a uma opção local depois de teste próprio; conserve o roteiro de sandbox até lá | 02.08, 02.10–02.13, 03.04–03.06, 03.10–03.11 |

Para oferecer o modo emulado num lab novo, teste o código da aula até o fim, inclusive leituras, novo `plan` e limpeza. Para drift, refresh e importação, teste também a ação externa exata feita pelo aluno; um `apply` inicial bem-sucedido por si só não valida esses roteiros.
