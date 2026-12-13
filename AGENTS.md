# Regras do projeto para agentes de IA

Este arquivo é lido por qualquer agente que trabalhe neste repositório. Mantenha-o curto: detalhes ficam nas skills e na pasta `docs/`.

## Idioma
- Documentação e mensagens de commit em português do Brasil.
- Nomes no código (variáveis, funções, classes) seguem a convenção definida nos ADRs do projeto.

## Fonte de verdade
1. As specs em `specs/` definem **o que** construir.
2. Os ADRs em `docs/adr/` definem **com o que** construir e o que é proibido.
3. Os diagramas em `docs/` definem estrutura, dados e ordem dos eventos.

Se o código e a spec discordarem, a spec vence. Se a spec estiver ambígua ou incompleta, **pare e pergunte**. Não invente requisitos.

## Forma de trabalhar
- Trabalhe **uma tarefa por vez**, seguindo `specs/<funcionalidade>/tasks.md`.
- Antes de implementar, confirme quais critérios de aceite da spec a tarefa cobre.
- Toda tarefa termina com testes passando e um commit pequeno, com mensagem clara.
- Não troque tecnologias, bibliotecas ou estrutura de pastas sem um ADR novo aprovado.
- Não apague nem reescreva specs ou ADRs sem pedido explícito.

## Issues e Pull Requests
- Pedidos chegam como issues (formulários em `.github/ISSUE_TEMPLATE/`). A issue é rascunho; a spec ou o ADR no repositório é o que vale.
- Todo Pull Request menciona a issue que resolve: `Fecha #N`.
- Peça confirmação antes de criar, comentar, rotular ou fechar issues.

## Segurança
- Nunca leia, edite ou exiba arquivos `.env`. Use `.env.example` para saber quais variáveis existem.
- Nunca escreva chaves, senhas ou tokens no código, em commits ou em mensagens.

## Ferramentas do kit
- `/novo-projeto`: inicia a visão do projeto a partir de uma entrevista.
- Skill `criar-adr`: registra uma decisão técnica.
- Skill `criar-spec`: escreve a spec de uma funcionalidade.
- Subagent `revisor-de-spec`: revisa uma spec antes da implementação.
