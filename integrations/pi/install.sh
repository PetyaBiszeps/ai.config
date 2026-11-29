#!/usr/bin/env sh

set -eu

PLUGIN="ponytail"
PACKAGE="git:github.com/DietrichGebert/$PLUGIN"

if ! command -v pi >/dev/null 2>&1; then
  echo "Error: Pi is not installed" >&2
  exit 1
fi

if pi list | grep -Fq "$PACKAGE"; then
  echo "==> Pi $PLUGIN already installed"
  exit 0
fi

echo "==> Installing Pi $PLUGIN"
pi install "$PACKAGE"
