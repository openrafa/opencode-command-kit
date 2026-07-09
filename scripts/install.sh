#!/usr/bin/env bash
set -euo pipefail

TARGET="$HOME/.config/opencode"
DRY_RUN=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:?missing value for --target}"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      echo "Usage: install.sh [--dry-run] [--target DIR]"
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

copy_dir() {
  local src="$1"
  local dst="$2"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "Would copy $src -> $dst"
  else
    mkdir -p "$dst"
    cp -R "$src"/. "$dst"/
  fi
}

copy_dir "$ROOT_DIR/commands" "$TARGET/commands"
copy_dir "$ROOT_DIR/agents" "$TARGET/agents"

echo "OpenCode command kit installation complete. Target: $TARGET"
