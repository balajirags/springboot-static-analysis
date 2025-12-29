#!/bin/sh
# Installer for ThoughtWorks Talisman (places binary under .githooks/tools/talisman)
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TOOLS_DIR="$ROOT_DIR/.githooks/tools"
mkdir -p "$TOOLS_DIR"

echo "Installing Talisman to $TOOLS_DIR"

if command -v brew >/dev/null 2>&1; then
  echo "Homebrew detected — installing talisman via brew"
  brew install talisman || { echo "brew install talisman failed" >&2; exit 1; }
  echo "talisman installed via brew"
  exit 0
fi

OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"

if [ "$OS" = "darwin" ]; then
  FILE_NAME="talisman_darwin_amd64"
elif [ "$OS" = "linux" ]; then
  FILE_NAME="talisman_linux_amd64"
else
  echo "Unsupported OS: $OS. Please install talisman manually." >&2
  exit 1
fi

URL="https://github.com/thoughtworks/talisman/releases/latest/download/$FILE_NAME"
DEST="$TOOLS_DIR/talisman"

echo "Downloading $URL"
if command -v curl >/dev/null 2>&1; then
  curl -L -o "$DEST" "$URL"
elif command -v wget >/dev/null 2>&1; then
  wget -O "$DEST" "$URL"
else
  echo "Neither curl nor wget available; please install talisman manually." >&2
  exit 1
fi

chmod +x "$DEST"
echo "Talisman installed to $DEST"
echo "You can make it available system-wide or keep it here. The pre-commit hook will use it from .githooks/tools/talisman if present."
exit 0
