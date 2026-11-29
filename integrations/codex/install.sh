#!/usr/bin/env sh

set -eu

PLUGIN="ponytail"
MARKETPLACE="ponytail"
PACKAGE="$PLUGIN@$MARKETPLACE"

if ! command -v codex >/dev/null 2>&1; then
  echo "==> Skip: Codex CLI is not installed"
  exit 0
fi

if codex plugin list --json | grep -Fq "\"$PACKAGE\""; then
  echo "==> Codex $PLUGIN already installed"
  exit 0
fi

if ! codex plugin marketplace list | grep -Fq "$MARKETPLACE"; then
  echo "==> Adding $MARKETPLACE marketplace"
  codex plugin marketplace add DietrichGebert/ponytail
fi

echo "==> Installing Codex $PLUGIN"
codex plugin add "$PACKAGE"
