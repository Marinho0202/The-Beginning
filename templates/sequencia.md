# Sequência: <Nome do fluxo>

Ordem dos eventos de um fluxo importante, do início ao fim.

```mermaid
sequenceDiagram
    actor U as Usuário
    participant W as Aplicação web
    participant A as API
    participant D as Banco de dados

    U->>W: <ação do usuário>
    W->>A: <requisição>
    A->>D: <consulta / gravação>
    D-->>A: <resultado>
    alt sucesso
        A-->>W: <resposta de sucesso>
        W-->>U: <o que o usuário vê>
    else falha
        A-->>W: <erro>
        W-->>U: <mensagem de erro>
    end
```

## Notas
- Specs relacionadas: `specs/<NNN-nome>/spec.md`
- Regras de negócio envolvidas: <RN-xx>
