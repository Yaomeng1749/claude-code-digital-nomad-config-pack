#!/usr/bin/env bash
set -euo pipefail

PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$PACKAGE_DIR/claude-home"
DST="${CLAUDE_HOME:-$HOME/.claude}"
STAMP="$(date +%Y%m%d-%H%M%S)"

if [ ! -d "$SRC" ]; then
  echo "ERROR: package payload not found: $SRC" >&2
  exit 1
fi

if ! command -v rsync >/dev/null 2>&1; then
  echo "ERROR: rsync is required. macOS has it by default; on Linux install rsync first." >&2
  exit 1
fi

mkdir -p "$DST"

BACKUP="$HOME/.claude-config-backup-$STAMP"
mkdir -p "$BACKUP"
rsync -a \
  --exclude='projects/' \
  --exclude='sessions/' \
  --exclude='session-data/' \
  --exclude='session-env/' \
  --exclude='history.jsonl' \
  --exclude='*.log' \
  --exclude='*.sqlite' \
  --exclude='*.sqlite-*' \
  --exclude='auth.json' \
  "$DST/" "$BACKUP/" >/dev/null 2>&1 || true

rsync -a \
  --exclude='.DS_Store' \
  --exclude='.git/' \
  --exclude='projects/' \
  --exclude='sessions/' \
  --exclude='session-data/' \
  --exclude='session-env/' \
  --exclude='history.jsonl' \
  --exclude='*.log' \
  --exclude='*.sqlite' \
  --exclude='*.sqlite-*' \
  --exclude='auth.json' \
  "$SRC/" "$DST/"

if command -v perl >/dev/null 2>&1; then
  find "$DST" -type f \( \
    -name '*.md' -o -name '*.json' -o -name '*.toml' -o -name '*.yaml' -o -name '*.yml' -o \
    -name '*.js' -o -name '*.mjs' -o -name '*.cjs' -o -name '*.sh' -o -name '*.py' -o \
    -name '*.txt' -o -name '*.rules' \
  \) -print0 | xargs -0 perl -pi -e 's#__HOME__#$ENV{HOME}#g'
else
  echo "WARN: perl not found; absolute __HOME__ paths were not rewritten." >&2
fi

find "$DST/scripts" "$DST/skills" -type f \( -name '*.sh' -o -name '*.py' -o -name '*.js' \) -exec chmod +x {} + 2>/dev/null || true

cat <<EOF
Claude Code config installed.

Target: $DST
Backup: $BACKUP

Next steps:
1. Restart Claude Code.
2. If this is a fresh machine, run Claude Code login/auth setup.
3. Verify with: claude --version
4. Optional smoke test: open Claude Code and ask it to list available skills.
EOF
