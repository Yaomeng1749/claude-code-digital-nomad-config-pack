#!/usr/bin/env bash
set -euo pipefail

PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$PACKAGE_DIR/claude-home"
STAMP="$(date +%Y%m%d-%H%M%S)"
SCOPE="global"
PROJECT_DIR=""
DST_OVERRIDE=""

usage() {
  cat <<'EOF'
Usage:
  bash install.sh
  bash install.sh --scope global
  bash install.sh --scope project --project-dir /path/to/project
  bash install.sh --target /custom/claude-home

Options:
  --scope global|project   Install globally to ~/.claude or locally to <project>/.claude.
  --project-dir PATH       Project root for --scope project. Defaults to current directory.
  --target PATH            Custom target directory. Overrides the default target path.
  -h, --help               Show this help.
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --scope)
      if [ "$#" -lt 2 ]; then
        echo "ERROR: --scope requires a value." >&2
        exit 1
      fi
      SCOPE="${2:-}"
      shift 2
      ;;
    --project-dir)
      if [ "$#" -lt 2 ]; then
        echo "ERROR: --project-dir requires a path." >&2
        exit 1
      fi
      PROJECT_DIR="${2:-}"
      shift 2
      ;;
    --target)
      if [ "$#" -lt 2 ]; then
        echo "ERROR: --target requires a path." >&2
        exit 1
      fi
      DST_OVERRIDE="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "ERROR: unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

case "$SCOPE" in
  global|project) ;;
  *)
    echo "ERROR: --scope must be either 'global' or 'project'." >&2
    exit 1
    ;;
esac

if [ ! -d "$SRC" ]; then
  echo "ERROR: package payload not found: $SRC" >&2
  exit 1
fi

if ! command -v rsync >/dev/null 2>&1; then
  echo "ERROR: rsync is required. macOS has it by default; on Linux install rsync first." >&2
  exit 1
fi

if [ "$SCOPE" = "project" ]; then
  PROJECT_DIR="${PROJECT_DIR:-$PWD}"
  mkdir -p "$PROJECT_DIR"
  PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"
  DST="${DST_OVERRIDE:-$PROJECT_DIR/.claude}"
  BACKUP="$PROJECT_DIR/.claude-config-backup-$STAMP"
else
  DST="${DST_OVERRIDE:-${CLAUDE_HOME:-$HOME/.claude}}"
  if [ -n "$DST_OVERRIDE" ]; then
    BACKUP="$DST-config-backup-$STAMP"
  else
    BACKUP="$HOME/.claude-config-backup-$STAMP"
  fi
fi

mkdir -p "$DST"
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

if [ "$SCOPE" = "project" ]; then
  PROJECT_CLAUDE="$PROJECT_DIR/CLAUDE.md"
  MARKER_START="<!-- ClaudeCode-Config-Pack project install: start -->"

  if [ -f "$PROJECT_CLAUDE" ] && grep -Fq "$MARKER_START" "$PROJECT_CLAUDE"; then
    :
  else
    if [ -f "$PROJECT_CLAUDE" ]; then
      cp "$PROJECT_CLAUDE" "$PROJECT_CLAUDE.backup-$STAMP"
      printf '\n' >> "$PROJECT_CLAUDE"
    fi
    cat >> "$PROJECT_CLAUDE" <<'EOF'
<!-- ClaudeCode-Config-Pack project install: start -->

## Claude Code Digital Nomad Config Pack

This project has a local Claude Code configuration pack installed under `.claude/`.
Before using pack-specific skills, agents, commands, rules, hooks, or scripts, read:

- `.claude/AGENTS.md`
- `.claude/CLAUDE.md`

Use project-local assets from `.claude/skills`, `.claude/agents`, `.claude/commands`, `.claude/plugins`, `.claude/rules`, `.claude/hooks`, and `.claude/scripts` before falling back to global configuration.

<!-- ClaudeCode-Config-Pack project install: end -->
EOF
  fi
fi

cat <<EOF
Claude Code config installed.

Scope: $SCOPE
Target: $DST
Backup: $BACKUP
EOF

if [ "$SCOPE" = "project" ]; then
  cat <<EOF
Project root: $PROJECT_DIR
Project entry: $PROJECT_CLAUDE

Next steps:
1. Open Claude Code from the project root.
2. Ask Claude Code to read CLAUDE.md, then list project-local skills, agents, and commands from .claude/.
3. If this project already had CLAUDE.md, a timestamped backup was created next to it.
EOF
else
  cat <<'EOF'

Next steps:
1. Restart Claude Code.
2. If this is a fresh machine, run Claude Code login/auth setup.
3. Verify with: claude --version
4. Optional smoke test: open Claude Code and ask it to list available skills.
EOF
fi
