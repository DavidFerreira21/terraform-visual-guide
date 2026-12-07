# 🧪 Lab 01.05 · Confirme o ambiente antes de rodar Terraform

[← Lab 01.04](../../providers/lab/README.md) · [↑ Aula](../README.md) · [Camada 01](../../README.md) · [Lab 01.06 →](../../resources-data-sources/lab/README.md)

## Objetivo e hipótese

Faça duas leituras no AWS Emulator: a identidade da sua sessão e a lista de buckets. A conta exibida deve ser a conta local informada pelo script. Um emulador recém-iniciado deve responder com uma lista vazia.

**Ambiente e custo:** Linux ou WSL, Bash, curl, Terraform e AWS CLI v2. Não precisa de conta AWS, SSO ou credencial real. Este lab não executa Terraform nem cria recursos. O fluxo com Terraform nas próximas aulas foi validado com Terraform 1.17.2, provider AWS 5.100.0 e AWS Emulator 1.0.1109.

## 1 · Inicie o emulador

Instale pelo [guia oficial para Linux](https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-linux.html). No WSL, instale as ferramentas no Linux, não no PowerShell. Se precisar reproduzir a versão testada, veja [como instalar uma versão específica](https://docs.aws.amazon.com/emulator/latest/userguide/versioning.html#finding-and-installing-a-specific-version). A AWS tem uma [opção com Docker](https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-docker.html), mas os passos abaixo foram verificados com o processo nativo em Linux.

No primeiro terminal, rode e deixe aberto:

```bash
aws-emulator -v
aws-emulator --telemetry off
```

## 2 · Confira as duas evidências

No segundo terminal, entre na raiz do repositório e abra a sessão local:

```bash
bash scripts/aws-emulator-shell.sh
```

Confira se apareceu `(tvg-emulador)` e o endereço `https://127.0.0.1:9297`. O script verifica o endpoint e configura as credenciais e o certificado gerados pelo emulador. Ele não herda seu perfil da AWS real.

```bash
aws sts get-caller-identity --query Account --output text
aws s3api list-buckets --query 'Buckets[].Name' --output json
```

Compare o ID do primeiro comando com o da mensagem de abertura. A lista deve ser `[]` se a instância foi iniciada agora. Esses comandos não criam nada. Não rode `aws sso login` nesse terminal.

## Evidência e diagnóstico

- [ ] A conta retornada bate com a que a sessão local mostrou.
- [ ] A lista do S3 vem da API do emulador, mesmo sem uma conta AWS.
- Se o script disser que falta configuração ou que a conexão falhou, confira se o primeiro terminal continua aberto na porta 9297. Não troque para um perfil da AWS real para contornar a falha.
- Se a lista não estiver vazia, você pode estar usando uma instância de um exercício anterior. Não apague nada para forçar o resultado esperado.

## Limpeza e próximo passo

Digite `exit` pra fechar apenas a sessão local. Como não criou nenhum recurso, pode parar o emulador com Ctrl+C no primeiro terminal. Se for seguir agora, mantenha o emulador e a sessão abertos e vá para o [Lab 01.06](../../resources-data-sources/lab/README.md).

Antes do primeiro `apply`, use uma cópia limpa da pasta do lab. O `terraform init` pode precisar da internet para baixar o provider, mas não precisa de uma conta AWS. Se quiser executar na AWS real em outro momento, use outra cópia, sem levar state nem plano salvo, e siga o [guia de sandbox](../../../../docs/ambiente-aws.md).
