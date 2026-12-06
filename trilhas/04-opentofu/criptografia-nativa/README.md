# 04.03 · Criptografia nativa de state e plan

[← Anterior](../migracao-segura/README.md) · [↑ Camada 04](../README.md) · [🧪 Lab 04.03](lab/README.md) · [Próxima →](../sources-e-avaliacao-antecipada/README.md)

<img src="assets/infografico.webp" alt="O OpenTofu cifra os artefatos antes de gravar em disco ou no backend" width="85%">

**Objetivo:** distinguir o que a criptografia nativa protege, por que o plan também merece atenção e como migrar um state existente sem perder a capacidade de lê-lo.

Na aula de [proteção do state](../../03-operacao-segura/proteger-state/README.md) você viu que o terminal pode ocultar um valor ainda presente no arquivo. **Cifrar** muda o conteúdo do arquivo para que, sem a chave, ele não possa ser lido. O aluno vai comparar o mesmo arquivo antes e depois de configurar a proteção.

## Onde acontece a proteção

No S3 com criptografia do lado do servidor (SSE), é o serviço que recebe os dados e os cifra em repouso. Na criptografia nativa do OpenTofu, o motor cifra o conteúdo **antes** da gravação em disco ou do envio ao backend. As duas proteções podem coexistir. Quem consegue ler o objeto no bucket não necessariamente consegue interpretar o conteúdo cifrado pelo OpenTofu. Isso depende também do acesso às chaves.

O state e um plan binário podem conter informações que o terminal não mostra. Marcar um output como `sensitive` altera a exibição normal, não cifra o arquivo. O OpenTofu configura state e plan separadamente. O usuário ou runner autorizado ainda consegue decifrar os artefatos: proteja credenciais, logs, exports e o ambiente de execução.

## O caminho de migração

O lab parte de um state local, em texto claro, contendo um dado fictício. O método novo é AES-GCM, com uma chave derivada de uma frase-secreta de laboratório (PBKDF2). Durante a transição, `fallback` autoriza **ler** o formato antigo; o método principal decide como **gravar**. Depois de regravar e verificar, retire o fallback em texto claro e exija o novo formato. Os snapshots e plans antigos não ficam criptografados por mágica.

Antes de habilitar em ambiente real, planeje recuperação e rotação de chaves. Valide restore e acesso ao material criptográfico de forma controlada. Uma chave perdida pode deixar state e plans irrecuperáveis; não tente corrigir isso apagando o state e rodando apply. Para uma reversão formal, o método antigo continua disponível para ler, mas a decisão de gravar novamente sem criptografia deve ser explícita, validada e autorizada.

## Revise

1. Em que ponto o S3 SSE e o OpenTofu cifram os dados?
2. Por que proteger o state não protege automaticamente um plan salvo?
3. O que o fallback faz no primeiro apply e por que retirá-lo depois?

## Referências oficiais

- [OpenTofu: criptografia de state e plan, fallback e reversão](https://opentofu.org/docs/v1.13/language/state/encryption/)
- [Amazon S3: criptografia do lado do servidor](https://docs.aws.amazon.com/AmazonS3/latest/userguide/serv-side-encryption.html)
