#!/usr/bin/env sh

set -eu

MARKETPLACE="ponytail"
PACKAGE="ponytail@$MARKETPLACE"

if ! command -v claude >/dev/null 2>&1; then
  echo "==> Skip: Claude Code is not installed"
  exit 0
fi

if claude plugin list | grep -Fq "$PACKAGE"; then
  echo "==> Claude Ponytail already installed"
  exit 0
fi

if ! claude plugin marketplace list | grep -Fq "$MARKETPLACE"; then
  claude plugin marketplace add DietrichGebert/ponytail --scope user
fi

echo "==> Installing Claude Ponytail"
claude plugin install "$PACKAGE" --scope user
