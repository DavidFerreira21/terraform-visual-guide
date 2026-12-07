# Preparar um ambiente AWS de laboratório

[⌂ Início](../README.md) · [Guia dos labs](labs.md)

Use uma conta **de sandbox**, separada de produção e de ambientes compartilhados. Alguns exercícios só precisam do CLI local; outros fazem leituras na AWS ou criam recursos temporários. Cada roteiro indica qual caso se aplica. Para os labs sinalizados, o [AWS Emulator](../trilhas/01-fundamentos/aws-emulator/README.md) é uma opção sem conta AWS; não reutilize seu state na sandbox.

## 1. Instale e confira

- [Terraform CLI](https://developer.hashicorp.com/terraform/install). Quando a aula pedir OpenTofu, use o [guia oficial de instalação](https://opentofu.org/docs/intro/install/).
- [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html). Git é recomendado pra clonar este guia.
- Use seu acesso de sandbox com credenciais temporárias, por exemplo [AWS IAM Identity Center](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-sso.html). Não crie chaves de IAM para acompanhar a trilha.

```bash
terraform version
aws --version
aws sso login --profile terraform-lab   # se o seu acesso for via IAM Identity Center
export AWS_PROFILE=terraform-lab       # substitua pelo nome real do seu perfil
export AWS_REGION=us-east-1             # troque se o lab ou sua conta exigir
aws sts get-caller-identity
```

Confira visualmente `Account` e `Arn`. Pare se não reconhecer a conta ou a role. Se o código definir um perfil, alias ou role explicitamente, verifique **também** essa identidade antes de aplicar. No PowerShell, use `$env:AWS_PROFILE = "terraform-lab"` e `$env:AWS_REGION = "us-east-1"`. Não cole credenciais, tokens, saídas de state ou contas reais em issues.

## 2. Restrinja o alcance

- Execute numa cópia de trabalho do lab, com seu próprio state. Não aponte para backend ou bucket compartilhado. Use os nomes e chaves isolados indicados no roteiro.
- Peça somente as permissões de leitura e escrita que aquele lab exige. Não troque para uma role administrativa só pra contornar erro de permissão.
- Recursos S3 podem gerar cobrança por armazenamento, operações e versões. Use apenas dados artificiais pequenos e pare no plan quando o objetivo já tiver sido demonstrado. Consulte [preços do S3](https://aws.amazon.com/s3/pricing/) antes de criar recursos.

## 3. Antes de aplicar, depois de limpar

Leia as ações, endereços e substituições no plan. Se aparecer recurso fora do exercício, não aplique. Na limpeza, revise o plano de destruição e confirme que ele lista apenas recursos do lab; preserve o state até verificar a remoção. Em bucket versionado, objetos e versões de teste podem impedir a exclusão; siga o roteiro, não esvazie bucket por engano. Não inclua `-auto-approve` na sua rotina de aprendizado.
