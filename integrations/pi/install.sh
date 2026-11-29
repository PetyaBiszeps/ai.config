#!/usr/bin/env sh

set -eu

PACKAGE="git:github.com/DietrichGebert/ponytail"

if ! command -v pi >/dev/null 2>&1; then
  echo "==> Skip: Pi is not installed"
  exit 0
fi

if pi list | grep -Fq "$PACKAGE"; then
  echo "==> Pi Ponytail already installed"
  exit 0
fi

echo "==> Installing Pi Ponytail"
pi install "$PACKAGE"
