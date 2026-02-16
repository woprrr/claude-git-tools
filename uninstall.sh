#!/bin/bash
#
# Uninstall all claude-git-tools from ~/.local/bin
#

set -euo pipefail

INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

removed=0
for tool in "$SCRIPT_DIR"/bin/git-*; do
  [ -f "$tool" ] || continue
  name=$(basename "$tool")
  if [ -f "$INSTALL_DIR/$name" ]; then
    rm "$INSTALL_DIR/$name"
    echo "  Removed $name"
    removed=$((removed + 1))
  fi
done

echo ""
echo "$removed tool(s) removed from $INSTALL_DIR"
