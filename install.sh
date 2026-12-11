#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="${REPO_DIR}/skills/tinkercad-circuits"
TARGET_DIR="${HOME}/.gemini/config/skills"
MODE="symlink"

usage() {
  cat <<EOF
Usage: $(basename "$0") [--target <dir>] [--copy]

Install the tinkercad-circuits AI agent skill into your coding agent's skills directory.

Options:
  --target <dir>   Destination skills directory (default: ~/.gemini/config/skills)
  --copy           Copy skill folder instead of creating a symlink
  -h, --help       Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET_DIR="$2"
      shift 2
      ;;
    --copy)
      MODE="copy"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

mkdir -p "$TARGET_DIR"
DEST="${TARGET_DIR}/tinkercad-circuits"
rm -rf "$DEST"

if [[ "$MODE" == "copy" ]]; then
  cp -r "$SKILL_SRC" "$DEST"
  echo "Copied: tinkercad-circuits -> $DEST"
else
  ln -s "$SKILL_SRC" "$DEST"
  echo "Linked: tinkercad-circuits -> $DEST"
fi
