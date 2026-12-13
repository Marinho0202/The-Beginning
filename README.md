# The beginning

Kit inicial (*starter kit*) para criar projetos com **Spec-Driven Development (SDD)** usando agentes de IA.

A ideia: em vez de pedir código solto para a IA (*vibe coding* comum), cada projeto começa por uma **especificação clara**. O agente lê essa especificação e implementa a partir dela. Quanto melhor a especificação, menos a IA precisa adivinhar, e mais leve pode ser o modelo usado.

Este repositório é um **template**: clique em **"Use this template"** no GitHub para começar um projeto novo a partir dele.

> Inspirado na proposta de "Vibe Coding Sensato" (SDD + Análise Estruturada de Sistemas aplicada a agentes).

---

## Onde cada conceito mora

| Conceito | O que é | Onde fica neste kit |
|---|---|---|
| **Harness** | O ambiente que roda o agente (Claude Code, Antigravity, Codex, Cursor) | Fora do repositório. O kit só traz a configuração que o harness lê |
| **Context** | O que o agente sabe sobre o projeto | `AGENTS.md` (regras base) e `CLAUDE.md` (aponta para ele) |
| **Skill** | Um "manual" reutilizável que o agente carrega quando precisa | `.claude/skills/` |
| **Subagent** | Um ajudante com contexto isolado, para uma tarefa específica | `.claude/agents/` |
| **Command** | Um atalho que você dispara com `/nome` | `.claude/commands/` |
| **Hook** | Uma regra automática ligada a um evento ("antes de X, faça Y") | `.claude/settings.json` + `.claude/hooks/` |
| **Tools / MCP** | Ferramentas externas que o agente pode usar | `.mcp.json` |
| **Spec** | A fonte de verdade de cada funcionalidade | `templates/` (modelos) e `specs/` (as specs do projeto) |

Explicações mais completas em [`docs/conceitos.md`](docs/conceitos.md).

---

## Fluxo de trabalho

```
1. Visão          → o que o sistema resolve e para quem        (templates/00-visao.md)
2. Arquitetura    → as peças e como se ligam (C4)              (templates/c4-contexto.md)
3. Dados          → entidades e relacionamentos (EER)          (templates/eer.md)
4. Decisões       → tecnologias e limites (ADR)                (templates/adr.md)
5. Sequências     → a ordem dos eventos nos fluxos principais  (templates/sequencia.md)
6. Spec           → regras de negócio + critérios de aceite    (templates/spec.md)
7. Plano e tarefas→ como implementar, em passos verificáveis   (templates/plan.md, tasks.md)
8. Implementação  → o agente executa tarefa por tarefa
```

Regra de ouro: **não pular para o passo 8**. Se a spec está ambígua, o agente para e pergunta.

## Como começar um projeto

1. Crie um repositório novo a partir deste template.
2. Abra a pasta no seu harness (Claude Code, Antigravity...).
3. No Claude Code, rode `/novo-projeto`: ele faz perguntas e preenche a visão inicial.
4. Siga o fluxo acima, um passo por vez, com um commit ao fim de cada passo.

## Acompanhando no GitHub

Pedidos entram por **formulários de issue** (nova funcionalidade, decisão técnica, problema) e o andamento aparece num **quadro Kanban** do GitHub Projects. Ao criar um projeto a partir do template, siga a configuração em [`docs/github.md`](docs/github.md): labels e quadro não são copiados automaticamente.

## Trocando de motor (modelo ou ferramenta)

Tudo o que o agente precisa saber está em arquivos deste repositório, não dentro de uma ferramenta. Por isso dá para trocar de modelo ou de harness entre tarefas sem perder o contexto. Veja [`docs/motores.md`](docs/motores.md).

## Segurança

- `.env` está no `.gitignore` e nunca deve ser enviado ao GitHub. Use `.env.example` para documentar as variáveis.
- Um **hook** bloqueia o agente de ler ou editar arquivos `.env` (veja `.claude/hooks/proteger-segredos.sh`).

## Estrutura

```
The-beginning/
├── AGENTS.md            regras base para qualquer agente
├── CLAUDE.md            ponte para o Claude Code (importa o AGENTS.md)
├── .mcp.json            ferramentas MCP do projeto
├── .claude/
│   ├── settings.json    permissões e hooks
│   ├── hooks/           scripts dos hooks
│   ├── skills/          skills reutilizáveis
│   ├── agents/          subagents
│   └── commands/        comandos /atalho
├── docs/                documentação do próprio kit
├── templates/           modelos de visão, C4, EER, ADR, sequência, spec, plano, tarefas
├── specs/               specs do projeto (uma pasta por funcionalidade)
├── src/                 código
└── tests/               testes que provam que a spec foi cumprida
```

## Status

🚧 Em construção. Este kit cresce conforme é usado em projetos reais: quando uma skill, hook ou template se prova útil num projeto, ele é promovido de volta para cá.
