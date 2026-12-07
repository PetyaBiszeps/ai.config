#!/usr/bin/env sh

set -eu

AI_CONFIG_DIR="$(cd "$(dirname "$0")/.." && pwd -P)"

. "$AI_CONFIG_DIR/scripts/utils/link.sh"

echo "==> Linking AI instructions"

link_path "$AI_CONFIG_DIR/instructions/AGENTS.md" "$HOME/.codex/AGENTS.md"
link_path "$AI_CONFIG_DIR/instructions/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
link_path "$AI_CONFIG_DIR/instructions/AGENTS.md" "$HOME/.pi/agent/AGENTS.md"

echo "==> Linking AI skills"

mkdir -p "$AI_CONFIG_DIR/skills"

for skill in "$AI_CONFIG_DIR"/skills/*; do
  [ -f "$skill/SKILL.md" ] || continue

  link_path "$skill" "$HOME/.agents/skills/$(basename "$skill")"
  link_path "$skill" "$HOME/.claude/skills/$(basename "$skill")"
done

echo "==> AI config applied"
