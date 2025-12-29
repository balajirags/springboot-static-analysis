#!/bin/sh
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
echo "Setting Git hooks path to .githooks in project root: $ROOT_DIR/.githooks"
git config core.hooksPath "$ROOT_DIR/.githooks"
echo "Done. To revert: git config --unset core.hooksPath" 
