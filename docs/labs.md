# Como usar os laboratórios

[⌂ Início](../README.md) · [Catálogo](catalogo.md) · [Ambiente AWS](ambiente-aws.md) · [AWS Emulator](../trilhas/01-fundamentos/aws-emulator/README.md)

1. **Preveja.** Leia a pergunta da aula e diga qual mudança você espera.
2. **Prepare.** Comece com o diretório indicado. Labs locais não precisam de credenciais; nos de AWS use uma sandbox ou, quando o roteiro indicar, o [emulador](../trilhas/01-fundamentos/aws-emulator/README.md).
3. **Observe.** O roteiro traz o sinal concreto procurado: ação do plan, endereço do state, diagnóstico, nova versão de um objeto ou teste. Não avance só porque um comando terminou.
4. **Experimente.** Faça a mudança proposta e compare as duas evidências. A explicação do resultado vale mais que repetir o comando.
5. **Limpe.** Siga o escopo de cada roteiro. Não apague o state antes de limpar recursos gerenciados. Se a aula seguinte reutilizar o ambiente, isso precisa estar explícito.

Não há provisionamento ou execução em AWS ao rodar `make validate`. Ele verifica a estrutura e a navegação do guia. Uma etapa de AWS presente no roteiro não significa que ela já foi homologada em nuvem; veja a [matriz](matriz-validacao.md).

## Primeiro percurso com o provider AWS

Escolha um modo: [Lab 01.05 com AWS Emulator](../trilhas/01-fundamentos/aws-emulator/lab/README.md), sem conta AWS, ou [AWS real em uma sandbox](ambiente-aws.md). Estes três roteiros são a mesma experiência, não três buckets:

| Passo | Onde rodar | Como saber se deu certo |
| --- | --- | --- |
| [01.08 · Criar](../trilhas/01-fundamentos/primeiro-ciclo/lab/README.md) | Cópia nova da pasta do lab 01.08. Anote onde ela está. | O S3 mostra versionamento habilitado e um novo plan não propõe mudanças. |
| [01.11 · Conferir](../trilhas/01-fundamentos/codigo-state-real/lab/README.md) | Volte à mesma pasta de 01.08, na mesma sessão e com o state preservado. | O nome gravado no state é o mesmo que você consulta no S3. |
| [01.12 · Remover](../trilhas/01-fundamentos/destruicao-segura/lab/README.md) | Ainda na pasta de 01.08. | O state não lista mais os recursos do exercício e o bucket não aparece no S3. |

Entre 01.08 e 01.11, os labs 01.09 e 01.10 usam cópias locais separadas. Se for parar no 01.08, limpe o bucket ali. Se for seguir, mantenha a pasta, o state e a sessão escolhida; no modo local, mantenha também a mesma instância do emulador aberta até destruir no 01.12. Consulte a [matriz de validação](matriz-validacao.md) antes de tratar o percurso como homologado.

## Teste com alguém que nunca usou Terraform

Envie só o link de [Primeiros passos](primeiros-passos.md) e peça que a pessoa tente as aulas 01.01 a 01.03 sem orientação por fora. Peça para anotar onde parou, em qual pasta estava, o comando ou termo que não entendeu e o que esperava ver. No fim, use as três perguntas da trilha para conferir se ela entendeu o porquê, não só se os comandos rodaram. Não peça credenciais, dados de conta nem arquivos de state.
