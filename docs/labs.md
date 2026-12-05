# Como usar os laboratórios

[⌂ Início](../README.md) · [Catálogo](catalogo.md) · [Ambiente AWS](ambiente-aws.md)

1. **Preveja.** Leia a pergunta da aula e diga qual mudança você espera.
2. **Prepare.** Comece com o diretório indicado. Labs locais não precisam de credenciais; nos de AWS use uma sandbox.
3. **Observe.** O roteiro traz o sinal concreto procurado: ação do plan, endereço do state, diagnóstico, nova versão de um objeto ou teste. Não avance só porque um comando terminou.
4. **Experimente.** Faça a mudança proposta e compare as duas evidências. A explicação do resultado vale mais que repetir o comando.
5. **Limpe.** Siga o escopo de cada roteiro. Não apague o state antes de limpar recursos gerenciados. Se a aula seguinte reutilizar o ambiente, isso precisa estar explícito.

Não há provisionamento ou execução em AWS ao rodar `make validate`. Ele verifica a estrutura e a navegação do guia. Uma etapa de AWS presente no roteiro não significa que ela já foi homologada em nuvem; veja a [matriz](matriz-validacao.md).
