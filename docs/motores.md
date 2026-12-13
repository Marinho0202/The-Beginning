# Trocando de motor

"Motor" aqui é o par **modelo + harness**. O kit foi pensado para que o projeto não dependa de nenhum deles.

## Três camadas
| Camada | Exemplos | Pode trocar? |
|---|---|---|
| Modelo | Claude Opus/Sonnet/Haiku, Gemini, GPT | Sim, entre tarefas |
| Harness | Claude Code, Antigravity, Codex, Cursor | Sim, entre tarefas |
| Projeto | specs, ADRs, diagramas, código, testes | É a parte fixa |

## Qual motor para qual tarefa
| Tarefa | Sugestão |
|---|---|
| Visão, arquitetura, ADRs, revisão de spec | Modelo mais forte: erros aqui custam caro depois |
| Implementar tarefas bem especificadas | Modelo médio ou rápido: com spec clara, rende bem e gasta menos |
| Testar telas no navegador | Harness com bom suporte a navegador |
| Segunda opinião | Um motor implementa, outro revisa |

## Regras para trocar sem bagunça
1. Troque **entre tarefas**, nunca no meio de uma.
2. Antes de trocar: tarefa terminada, testes passando, commit feito.
3. Um harness "principal" por projeto; os outros como apoio.
4. Nunca dois agentes editando os mesmos arquivos ao mesmo tempo.
5. Instruções sempre em arquivos do repositório (`AGENTS.md`, skills, specs), nunca só no chat de uma ferramenta.

## Compatibilidade
- `AGENTS.md` é a convenção usada por várias ferramentas para instruções de projeto. O `CLAUDE.md` deste kit apenas importa o `AGENTS.md`.
- A pasta `.claude/` é específica do Claude Code. Outras ferramentas têm pastas equivalentes; ao adotar uma delas no projeto, registre num ADR como ela será configurada.
- Convenções de ferramentas mudam rápido. Confira a documentação atual antes de depender de um recurso específico.
