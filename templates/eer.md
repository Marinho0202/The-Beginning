# Modelo de dados (EER)

Entidades, atributos e relacionamentos. Os nomes aqui são os mesmos usados nas specs e no código.

```mermaid
erDiagram
    CLIENTE ||--o{ PEDIDO : faz
    PEDIDO ||--|{ ITEM_PEDIDO : contem
    PRODUTO ||--o{ ITEM_PEDIDO : aparece_em

    CLIENTE {
        uuid id PK
        string nome
        string email UK
    }
    PEDIDO {
        uuid id PK
        uuid cliente_id FK
        datetime criado_em
        string status
    }
    ITEM_PEDIDO {
        uuid pedido_id FK
        uuid produto_id FK
        int quantidade
        decimal preco_unitario
    }
    PRODUTO {
        uuid id PK
        string nome
        decimal preco
    }
```

> As entidades acima são só um exemplo. Substitua pelas do seu projeto.

## Regras dos dados
| Regra | Descrição |
|---|---|
| <D-01> | <ex: `quantidade` deve ser maior que zero> |
