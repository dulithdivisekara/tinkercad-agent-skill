#!/usr/bin/env bash
# ==============================================================================
# tinkercad-agent-skill Installer
#
# Author:  Dulith Divisekara
# Email:   contact@dulith.me
# GitHub:  https://github.com/dulithdivisekara/tinkercad-agent-skill
# License: MIT
# ==============================================================================
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="${REPO_DIR}/skills/tinkercad-circuits"
TARGET_DIR="${HOME}/.gemini/config/skills"
MODE="symlink"

print_banner() {
  cat <<'EOF'
  _____ ___ _   _ _  _______ ____   ____    _    ____
 |_   _|_ _| \ | | |/ / ____|  _ \ / ___|  / \  |  _ \
   | |  | ||  \| | ' /|  _| | |_) | |     / _ \ | | | |
   | |  | || |\  | . \| |___|  _ <| |___ / ___ \| |_| |
   |_| |___|_| \_|_|\_\_____|_| \_\\____/_/   \_\____/
      AGENT SKILL INSTALLER  |  by Dulith Divisekara
EOF
}

usage() {
  cat <<EOF
Usage: $(basename "$0") [--target <dir>] [--copy]

Install the tinkercad-circuits AI agent skill into your coding agent's skills directory.
Created by Dulith Divisekara (https://github.com/dulithdivisekara).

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

print_banner
echo ""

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

echo "Done. Restart or prompt your AI agent to use the tinkercad-circuits skill."
