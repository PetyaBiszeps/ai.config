#!/usr/bin/env sh

set -eu

AI_CONFIG_DIR="$(cd "$(dirname "$0")/.." && pwd -P)"

. "$AI_CONFIG_DIR/scripts/utils/link.sh"

echo "==> Linking AI instructions"

link_path "$AI_CONFIG_DIR/instructions/AGENTS.md" "$HOME/.codex/AGENTS.md"
link_path "$AI_CONFIG_DIR/instructions/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
link_path "$AI_CONFIG_DIR/instructions/AGENTS.md" "$HOME/.pi/agent/AGENTS.md"

echo "==> Removing legacy AI skill links"

for target in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
  [ -L "$target" ] || continue

  case "$(readlink "$target")" in
    "$AI_CONFIG_DIR/skills"|"$AI_CONFIG_DIR/agents/skills")
      rm "$target"
      echo "Removed: $target"
      ;;
  esac
done

echo "==> AI config applied"
