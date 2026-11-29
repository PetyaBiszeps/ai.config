#!/usr/bin/env sh

set -eu

MARKETPLACE="ponytail"
PACKAGE="ponytail@$MARKETPLACE"

if ! command -v codex >/dev/null 2>&1; then
  echo "==> Skip: Codex CLI is not installed"
  exit 0
fi

if codex plugin list --json | grep -Fq "\"$PACKAGE\""; then
  echo "==> Codex Ponytail already installed"
  exit 0
fi

if ! codex plugin marketplace list | grep -Fq "$MARKETPLACE"; then
  codex plugin marketplace add DietrichGebert/ponytail
fi

echo "==> Installing Codex Ponytail"
codex plugin add "$PACKAGE"
