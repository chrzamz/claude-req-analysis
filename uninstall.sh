#!/bin/bash
set -e

SKILL_DIR="$HOME/.claude/skills/req-analysis"

if [ ! -d "$SKILL_DIR" ]; then
  echo "req-analysis skill not found at $SKILL_DIR"
  exit 0
fi

read -p "Remove $SKILL_DIR? [y/N] " confirm
if [[ "$confirm" != [yY] ]]; then
  echo "Aborted."
  exit 0
fi

rm -rf "$SKILL_DIR"
echo "Removed req-analysis skill."
