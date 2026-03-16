#!/bin/bash
set -e

SKILL_DIR="$HOME/.claude/skills/req-analysis"

if [ -d "$SKILL_DIR" ]; then
  echo "req-analysis skill already exists at $SKILL_DIR"
  read -p "Overwrite? [y/N] " confirm
  if [[ "$confirm" != [yY] ]]; then
    echo "Aborted."
    exit 0
  fi
  rm -rf "$SKILL_DIR"
fi

mkdir -p "$SKILL_DIR"
cp -r skill/* "$SKILL_DIR/"

echo "Installed to $SKILL_DIR"
echo ""
echo "Optional: install Python dependencies for Excel/Word parsing:"
echo "  pip install openpyxl python-docx"
echo ""
echo "Usage: /req-analysis <path-to-client-materials>"
