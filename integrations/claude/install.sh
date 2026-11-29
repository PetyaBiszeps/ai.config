#!/usr/bin/env sh

set -eu

PLUGIN="ponytail"
MARKETPLACE="ponytail"
PACKAGE="$PLUGIN@$MARKETPLACE"

if ! command -v claude >/dev/null 2>&1; then
  echo "==> Skip: Claude Code is not installed"
  exit 0
fi

if claude plugin list | grep -Fq "$PACKAGE"; then
  echo "==> Claude $PLUGIN already installed"
  exit 0
fi

if ! claude plugin marketplace list | grep -Fq "$MARKETPLACE"; then
  echo "==> Adding $MARKETPLACE marketplace"
  claude plugin marketplace add DietrichGebert/ponytail --scope user
fi

echo "==> Installing Claude $PLUGIN"
claude plugin install "$PACKAGE" --scope user
