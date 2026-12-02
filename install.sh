#!/usr/bin/env bash
# Instala o ai-loop em ~/.ai-loop e os comandos globais do Claude Code em ~/.claude/commands
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.ai-loop"

mkdir -p "$DEST" "$HOME/.claude/commands"
cp -R "$SRC/bin" "$SRC/templates" "$SRC/prompts" "$SRC/gates" "$DEST/"
chmod +x "$DEST/bin/ai-loop" "$DEST"/gates/*.sh
for f in "$SRC"/commands/*.md; do
  name="$(basename "$f")"
  if [ -e "$HOME/.claude/commands/$name" ] && ! cmp -s "$f" "$HOME/.claude/commands/$name"; then
    echo "já existe ~/.claude/commands/$name diferente — mantido (o novo foi salvo como $name.new)"
    cp "$f" "$HOME/.claude/commands/$name.new"
  else
    cp "$f" "$HOME/.claude/commands/"
  fi
done

echo "ai-loop instalado em $DEST"
echo "Comandos do Claude Code: /ai-init, /plan-ticket, /ticket"
for c in claude gemini git python3; do
  command -v "$c" >/dev/null || echo "AVISO: '$c' não encontrado no PATH"
done
echo "Opcional: adicione ao ~/.zshrc ->  export PATH=\"\$HOME/.ai-loop/bin:\$PATH\""
