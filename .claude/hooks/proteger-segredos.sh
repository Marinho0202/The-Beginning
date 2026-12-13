#!/usr/bin/env bash
# Hook PreToolUse: roda ANTES de o agente ler, editar, escrever ou executar algo.
# Se a ação envolver um arquivo .env (exceto .env.example), ela é bloqueada.
#
# Como funciona um hook:
#   - O harness envia os dados da ação em JSON pela entrada padrão (stdin).
#   - Saída 0  = pode seguir.
#   - Saída 2  = bloqueia; a mensagem em stderr é mostrada ao agente.

entrada="$(cat)"

# Ignora menções ao .env.example, que é seguro.
sem_exemplo="$(printf '%s' "$entrada" | sed 's/\.env\.example//g')"

# Procura .env no caminho do arquivo ou no comando de terminal.
if printf '%s' "$sem_exemplo" | grep -qE '"(file_path|command)"[[:space:]]*:[[:space:]]*"[^"]*\.env([^a-zA-Z0-9_]|")'; then
  echo "Bloqueado pelo hook proteger-segredos: arquivos .env contêm segredos e não podem ser lidos ou alterados pelo agente. Use .env.example." >&2
  exit 2
fi

exit 0
