# Padrão editorial

[⌂ Início](../README.md) · [Guia dos labs](labs.md) · [Catálogo](catalogo.md)

O Terraform Visual Guide segue a proposta do [Kubernetes Visual Guide](https://github.com/DavidFerreira21/kubernetes-visual-guide): **uma aula, um infográfico e um experimento**. A imagem responde uma pergunta. A explicação vem embaixo; não é preciso apertar todo o texto dentro do desenho.

- **Aula:** uma ideia central, um visual legível no celular, explicação do mecanismo, exemplo curto, limites relevantes e documentação oficial.
- **Lab:** hipótese, pré-requisitos, configuração que o aluno possa ler, comandos transparentes, observação esperada e desafio ou comparação. Declare se cria recursos, custos possíveis e como limpar.
- **Passo executável:** mostre a pasta, o arquivo a editar, o comando em bloco copiável e o sinal que o aluno deve procurar. Separe previsão de execução e diga quando parar. Se um lab depende de outro, informe o que preservar e onde retomar.
- **Linguagem:** português direto. Mantenha os nomes de recursos, flags e mensagens de erro em inglês quando forem a chave para o aluno localizar a informação.
- **Imagens:** cartões arredondados, fundo claro, setas ou comparações claras, roxo Terraform e amarelo ou azul de apoio. Inclua rótulo textual, não dependa só de cor. Os SVGs são editáveis e suas fontes ficam nos arquivos `assets/diagram.json`.
- **Validação:** execute `make generate` para atualizar catálogo, navegação e visuais, e depois `make validate`. Registre evidência de execução separadamente de revisão estática.

Um lab de queima de dinheiro, credenciais reais ou alterações de produção não faz parte do guia. A AWS é a referência dos exemplos, não uma exigência onde um experimento local já ensina o mecanismo.
