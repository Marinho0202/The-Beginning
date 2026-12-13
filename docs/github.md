# Acompanhando o projeto no GitHub

O repositório continua sendo a fonte de verdade. As **issues** são a porta de entrada (pedidos e decisões), e o **quadro Kanban** mostra em que passo cada coisa está.

## O ciclo

```
Issue "Nova funcionalidade"  →  skill criar-spec  →  specs/NNN-nome/spec.md
        (pedido)                  (agente pergunta o que faltar)

spec aprovada  →  plan.md + tasks.md  →  implementação  →  Pull Request "Fecha #N"
                                                               (issue fecha sozinha)
```

Decisões técnicas seguem o mesmo caminho: issue "Decisão técnica" → skill `criar-adr` → `docs/adr/NNNN-titulo.md`.

## Formulários (Issue Forms)

Ficam em `.github/ISSUE_TEMPLATE/` e já vêm com o template:

| Formulário | Para quê | Labels |
|---|---|---|
| 🌱 Nova funcionalidade | Pedir algo novo; vira spec | `spec`, `a-especificar` |
| 🧭 Decisão técnica | Discutir uma escolha; vira ADR | `adr` |
| 🐞 Problema | Algo não funciona como a spec diz | `bug` |

Issues em branco estão desativadas, para que todo pedido passe por um formulário.

## Configuração ao criar um projeto novo

Ao usar **"Use this template"**, o GitHub copia os arquivos, mas **não copia as labels nem o quadro**. Faça uma vez por projeto:

### 1. Labels
Com o [GitHub CLI](https://cli.github.com/) instalado, rode na pasta do projeto:

```bash
gh label create spec          --color 2DA44E --description "Funcionalidade que vira spec"
gh label create a-especificar --color FBCA04 --description "Pedido ainda sem spec escrita"
gh label create adr           --color 0969DA --description "Decisão técnica"
gh label create bug           --color D73A4A --description "Comportamento diferente da spec" --force
```

Ou crie pela página **Issues → Labels → New label** com os mesmos nomes.

### 2. Quadro Kanban (GitHub Projects)
1. No seu perfil, abra **Projects → New project → Board**.
2. Renomeie as colunas para o fluxo SDD:

   | Coluna | Significa |
   |---|---|
   | 📥 Entrada | Issue aberta, ainda sem spec |
   | ✍️ Especificando | Spec ou ADR sendo escrito |
   | ✅ Spec aprovada | Revisada, pronta para plano e tarefas |
   | 🔨 Implementando | Tarefas em execução |
   | 🎉 Concluído | PR aceito, issue fechada |

3. Em **⋯ → Workflows**, ative:
   - *Item added to project* → coluna **📥 Entrada**
   - *Item closed* → coluna **🎉 Concluído**
   - *Auto-add to project* → filtro `is:issue` deste repositório
4. No repositório, aba **Projects → Link a project**, e escolha o quadro.

Um único quadro pode acompanhar vários repositórios. Basta adicionar um filtro de auto-add para cada um.

## Regras
- Uma issue por funcionalidade ou decisão. Assuntos grandes viram várias issues.
- O texto da issue é o rascunho; o que vale é a spec ou o ADR no repositório.
- Todo Pull Request menciona a issue: `Fecha #12`.
- Repositório público: nunca coloque chaves, senhas ou conteúdo de `.env` em issues.
