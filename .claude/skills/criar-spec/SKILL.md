---
name: criar-spec
description: Escreve a especificação (spec) de uma funcionalidade, com regras de negócio e critérios de aceite testáveis. Use quando o usuário quiser definir uma nova funcionalidade antes de implementá-la.
---

# Criar uma spec

A spec diz **o que** a funcionalidade faz e **como saber se ficou certa**. Ela não escolhe tecnologia (isso é papel dos ADRs e do plano).

## Antes de escrever
0. Se o pedido veio de uma issue (ex: "#12"), leia com `gh issue view 12`. As respostas do formulário são o ponto de partida, mas confirme com o usuário o que estiver incompleto.
1. Leia a visão do projeto (`docs/00-visao.md`), o modelo de dados (`docs/arquitetura/eer.md`) e os ADRs aceitos.
2. Se algo necessário ainda não existe (por exemplo, a entidade no EER), avise o usuário antes de seguir.

## Passos
1. Descubra o próximo número em `specs/` e crie `specs/NNN-nome-curto/`.
2. Copie `templates/spec.md` para essa pasta e preencha.
3. Cada regra de negócio recebe um código (`RN-01`, `RN-02`...).
4. Cada critério de aceite usa o formato **Dado / Quando / Então** e aponta para as regras que cobre.
5. Liste em **Fora do escopo** o que a funcionalidade não faz.
6. Registre em **Perguntas em aberto** tudo o que você não sabe. Não preencha lacunas com suposições.
7. Se houver issue de origem, registre-a no campo **Origem** da spec (ex: `#12`).
8. Ao terminar, sugira rodar o subagent `revisor-de-spec` e, se houver issue, trocar a label `a-especificar` por `spec` (peça confirmação antes de alterar a issue).

## Qualidade
- Nada de termos vagos ("rápido", "fácil", "bonito") sem um número ou critério.
- Todo critério de aceite precisa poder virar um teste automatizado.
