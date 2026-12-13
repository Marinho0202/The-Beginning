# Arquitetura (modelo C4)

O modelo C4 descreve o sistema em níveis de zoom. Para começar, bastam os dois primeiros.

## Nível 1: Contexto
Quem usa o sistema e com quais sistemas externos ele conversa.

```mermaid
flowchart LR
    usuario["👤 <Tipo de usuário><br/><i>o que faz</i>"]
    sistema["🟦 <Nome do sistema><br/><i>o que oferece</i>"]
    externo["⬜ <Sistema externo><br/><i>ex: pagamento</i>"]

    usuario -->|"<usa para...>"| sistema
    sistema -->|"<envia/consulta...>"| externo
```

## Nível 2: Containers
As peças que rodam separadamente (site, API, banco de dados, serviços).

```mermaid
flowchart LR
    usuario["👤 <Usuário>"]
    subgraph sistema["<Nome do sistema>"]
        web["Aplicação web<br/><i>&lt;tecnologia, definida em ADR&gt;</i>"]
        api["API<br/><i>&lt;tecnologia&gt;</i>"]
        db[("Banco de dados<br/><i>&lt;tecnologia&gt;</i>")]
    end
    usuario --> web
    web -->|"HTTPS/JSON"| api
    api --> db
```

## Onde o código mora
| Container | Pasta |
|---|---|
| <Aplicação web> | `src/<pasta>` |
