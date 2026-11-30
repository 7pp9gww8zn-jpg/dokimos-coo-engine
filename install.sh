#!/bin/bash
# COO Engine installer for Mac. Paste this into Terminal:
#   curl -fsSL https://raw.githubusercontent.com/7pp9gww8zn-jpg/dokimos-coo-engine/main/install.sh | bash
# It installs or updates the COO Engine in your home folder (COO-Engine) and opens it
# in Claude Code or Codex. Your notes in COO-Engine/your-work are never changed.
# Written for the bash 3.2 that ships with macOS.
set -eu

REPO_TAR="https://github.com/7pp9gww8zn-jpg/dokimos-coo-engine/archive/refs/heads/main.tar.gz"
# COO_ENGINE_DIR and COO_ENGINE_NO_START exist for testing only.
DIR="${COO_ENGINE_DIR:-$HOME/COO-Engine}"

find_tool() {
  if command -v "$1" >/dev/null 2>&1; then
    command -v "$1"
  elif [ -n "${2:-}" ] && [ -x "$2" ]; then
    echo "$2"
  fi
}
CLAUDE="$(find_tool claude "$HOME/.local/bin/claude")"
CODEX="$(find_tool codex "")"

if [ -z "$CLAUDE" ] && [ -z "$CODEX" ]; then
  echo ""
  echo "Claude Code or Codex is not installed yet, or this window was opened before you installed it."
  echo "Install one of them, close this window, open a new Terminal window, then paste the COO Engine command again."
  echo "  Claude Code (Claude Pro):  curl -fsSL https://claude.ai/install.sh | bash"
  echo "  Codex (ChatGPT Plus):      curl -fsSL https://chatgpt.com/codex/install.sh | sh"
  exit 1
fi

echo "Downloading the COO Engine..."
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
if ! curl -fsSL "$REPO_TAR" | tar -xz -C "$TMP"; then
  echo "The COO Engine could not be downloaded. Check your internet connection and paste the command again."
  exit 1
fi
SRC="$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
if [ -z "$SRC" ] || [ ! -f "$SRC/coo-engine.md" ]; then
  echo "The download was incomplete. Paste the command again."
  exit 1
fi

# Copy file by file so an update overwrites the engine and never touches your-work.
mkdir -p "$DIR"
WORK_EXISTS=""
if [ -d "$DIR/your-work" ]; then WORK_EXISTS=1; fi
(cd "$SRC" && find . -type f) | while IFS= read -r f; do
  f="${f#./}"
  case "$f" in
    your-work/*) if [ -n "$WORK_EXISTS" ]; then continue; fi ;;
  esac
  mkdir -p "$DIR/$(dirname "$f")"
  cp "$SRC/$f" "$DIR/$f"
done

echo "Your COO Engine is in $DIR"
if [ -n "${COO_ENGINE_NO_START:-}" ]; then exit 0; fi
cd "$DIR"
echo "If it asks whether you trust this folder, choose Yes. If it does not start on its own, type start and press Enter."
if [ -n "$CLAUDE" ]; then
  if [ -n "$CODEX" ]; then
    echo "Opening it in Claude Code. To use Codex instead, close it and type:  cd ~/COO-Engine && codex start"
  fi
  echo "If nothing opens, type:  cd ~/COO-Engine && claude start"
  # The script itself arrives on stdin (curl | bash), so hand the tool the keyboard.
  exec "$CLAUDE" start </dev/tty
else
  echo "If nothing opens, type:  cd ~/COO-Engine && codex start"
  exec "$CODEX" start </dev/tty
fi
