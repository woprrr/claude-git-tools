#!/bin/bash
#
# Install all claude-git-tools to ~/.local/bin
#

set -euo pipefail

INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$INSTALL_DIR"

installed=0
for tool in "$SCRIPT_DIR"/bin/git-*; do
  [ -f "$tool" ] || continue
  name=$(basename "$tool")
  cp "$tool" "$INSTALL_DIR/$name"
  chmod +x "$INSTALL_DIR/$name"
  echo "  Installed $name"
  installed=$((installed + 1))
done

if [ "$installed" -eq 0 ]; then
  echo "No tools found in bin/"
  exit 1
fi

echo ""
echo "$installed tool(s) installed to $INSTALL_DIR"

if ! echo "$PATH" | grep -q "$INSTALL_DIR"; then
  echo ""
  echo "WARNING: $INSTALL_DIR is not in your PATH."
  echo "Add this to your shell profile:"
  echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
fi
