# Conceitos

Glossário do que este kit organiza. Cada termo tem uma analogia e o lugar onde aparece no repositório.

## Modelo (LLM)
O "cérebro" que raciocina e escreve: Claude Opus, Sonnet, Haiku, Gemini, GPT... Sozinho, ele só gera texto; não lê arquivos nem executa nada.

## Agente
O modelo dentro de um **laço de ação**: recebe uma tarefa, pensa, escolhe uma ferramenta, executa, lê o resultado e decide o próximo passo, até terminar.

## Harness
O ambiente que roda o agente e transforma o modelo em algo capaz de agir: Claude Code, Antigravity, Codex, Cursor. Ele cuida do laço, das ferramentas, da memória e dos limites de segurança.
*No kit*: o harness fica fora do repositório. O kit traz só a configuração que ele lê.

## Contexto e janela de contexto
A janela de contexto é tudo o que o modelo "enxerga" num momento. Ela tem tamanho limitado: informação demais atrapalha tanto quanto informação de menos.
*No kit*: `AGENTS.md` traz só o essencial. O resto fica em skills e documentos, carregados quando forem necessários.

## Skill
Um manual reutilizável (um arquivo `SKILL.md`) que ensina o agente a fazer um tipo de tarefa. A skill não executa nada sozinha: ela orienta o agente. Só a descrição fica sempre visível; o conteúdo completo entra no contexto quando a tarefa pede.
*No kit*: `.claude/skills/`.

## Tool (ferramenta)
Uma ação que o agente pode executar: ler um arquivo, rodar um comando, criar um evento na agenda.

## MCP (Model Context Protocol)
Um padrão aberto para conectar agentes a serviços externos, como um "USB" das IAs. Um servidor MCP oferece várias tools (o servidor do Gmail oferece "buscar e-mail", "criar rascunho"...).
*No kit*: `.mcp.json`.

## Subagent
Um ajudante com contexto próprio e isolado. Faz uma tarefa específica e devolve só o resumo, sem poluir a conversa principal. Pode ter menos ferramentas que o agente principal (o `revisor-de-spec` só lê).
*No kit*: `.claude/agents/`.

## Command (comando)
Um atalho que você dispara com `/nome`, com instruções prontas para uma tarefa frequente.
*No kit*: `.claude/commands/`.

## Hook
Uma regra automática ligada a um evento do harness: "antes de qualquer edição, rode este script". Diferente de uma skill, o hook não depende do raciocínio do modelo: ele sempre roda.
*No kit*: `.claude/settings.json` + `.claude/hooks/`.

## Spec-Driven Development (SDD)
Escrever primeiro a especificação (o que fazer e como verificar) e depois deixar o agente implementar a partir dela. A spec é a fonte de verdade; o código é consequência.
*No kit*: `templates/` e `specs/`.

## ADR (Architecture Decision Record)
Registro de uma decisão técnica: contexto, decisão, alternativas e consequências. Impede que o agente troque tecnologias por conta própria.
*No kit*: `templates/adr.md` → `docs/adr/`.
