---
name: criar-adr
description: Registra uma decisão técnica do projeto como ADR (Architecture Decision Record). Use quando for escolher ou trocar tecnologia, biblioteca, padrão de arquitetura, ou definir um limite que o agente não pode violar.
---

# Criar um ADR

Um ADR registra **uma** decisão: o contexto, o que foi decidido, as alternativas e as consequências. Ele impede que a decisão seja trocada sem discussão.

## Passos

1. Liste os ADRs existentes em `docs/adr/` e descubra o próximo número (`0001`, `0002`...).
2. Se a decisão veio de uma issue (ex: "#7"), leia com `gh issue view 7` e use as opções listadas lá. Confirme com o usuário a decisão, se ainda não estiver clara. Não decida sozinho.
3. Copie `templates/adr.md` para `docs/adr/NNNN-titulo-curto.md` (título em minúsculas, com hífens).
4. Preencha todas as seções. Em **Alternativas**, inclua pelo menos uma opção descartada e o motivo.
5. Status inicial: `Proposto`. Só mude para `Aceito` quando o usuário aprovar.
6. Se este ADR substitui outro, marque o antigo como `Substituído por NNNN` e não o apague.

## Regras
- Um ADR por decisão. Decisões grandes viram vários ADRs.
- Escreva de forma verificável: "usar PostgreSQL 16" em vez de "usar um banco bom".
- Limites vão na seção **Restrições para o agente**, em forma de lista objetiva.
