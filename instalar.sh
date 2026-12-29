#!/usr/bin/env bash
# Liga cada pasta de ./skills ao Claude Code e ao Codex (Linux, macOS, WSL).
# Não copia nada: cria um atalho (symlink), então "git pull" já atualiza os dois.
# Pode rodar quantas vezes quiser.
set -euo pipefail

origem="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

# Claude Code usa ~/.claude/skills; Codex usa ~/.agents/skills
for destino in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
    mkdir -p "$destino"

    for skill in "$origem"/*/; do
        skill="${skill%/}"
        nome="$(basename "$skill")"
        atalho="$destino/$nome"

        if [ ! -f "$skill/SKILL.md" ]; then
            echo "[PULADA] $nome: não tem SKILL.md"
        elif [ -e "$atalho" ] && [ ! -L "$atalho" ]; then
            echo "[PULADA] já existe uma pasta de verdade em $atalho. Apague ou renomeie e rode de novo."
        else
            ln -sfn "$skill" "$atalho"
            echo "[OK] $atalho"
        fi
    done
done
