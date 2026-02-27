#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
EXT_PATH="$REPO_ROOT/copy-last-response.ts"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/agent" "$TMP/cwd"
cd "$TMP/cwd"

PI_CODING_AGENT_DIR="$TMP/agent" \
  pi --no-session \
     --no-extensions \
     --no-skills \
     --no-prompt-templates \
     --no-themes \
     -e "$EXT_PATH"
