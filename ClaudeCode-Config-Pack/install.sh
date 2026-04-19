#!/usr/bin/env bash
set -euo pipefail

# 项目级 Claude Code 配置初始化脚本
# 将 claude-home/ 复制到项目 .claude/ 目录，不影响全局 ~/.claude 配置

PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$PACKAGE_DIR/claude-home"
PROJECT_ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
DST="$PROJECT_ROOT/.claude"

if [ ! -d "$SRC" ]; then
  echo "ERROR: 配置源目录不存在: $SRC" >&2
  exit 1
fi

if ! command -v rsync >/dev/null 2>&1; then
  echo "ERROR: rsync 是必需的。macOS 默认包含，Linux 请先安装 rsync。" >&2
  exit 1
fi

# 创建项目 .claude 目录
mkdir -p "$DST"

# 复制配置，保留 .claude 同级目录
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

# 替换 __HOME__ 占位符为项目根目录
if command -v perl >/dev/null 2>&1; then
  find "$DST" -type f \( \
    -name '*.md' -o -name '*.json' -o -name '*.toml' -o -name '*.yaml' -o -name '*.yml' -o \
    -name '*.js' -o -name '*.mjs' -o -name '*.cjs' -o -name '*.sh' -o -name '*.py' -o \
    -name '*.txt' -o -name '*.rules' \
  \) -print0 | xargs -0 perl -pi -e "s#__HOME__#$PROJECT_ROOT#g"
else
  echo "WARN: perl not found; __HOME__ paths were not rewritten." >&2
fi

# 设置脚本可执行权限
find "$DST/scripts" "$DST/skills" -type f \( -name '*.sh' -o -name '*.py' -o -name '*.js' \) -exec chmod +x {} + 2>/dev/null || true

# 创建 .gitignore 条目（如果需要）
if [ -f "$PROJECT_ROOT/.gitignore" ]; then
  if ! grep -q "^.claude/$" "$PROJECT_ROOT/.gitignore" 2>/dev/null; then
    echo ".claude/" >> "$PROJECT_ROOT/.gitignore"
    echo "已添加 .claude/ 到 .gitignore"
  fi
fi

cat <<EOF
Claude Code 项目级配置已初始化。

配置目录: $DST
项目目录: $PROJECT_ROOT

使用方式（选择一种）:

1. 环境变量（推荐）:
   export CLAUDE_CONFIG_DIR="$PROJECT_ROOT"
   claude

2. 命令行参数:
   claude --parent-dir "$PROJECT_ROOT"

3. 在项目内直接启动:
   cd "$PROJECT_ROOT"
   claude --parent-dir .

验证配置:
   claude --parent-dir "$PROJECT_ROOT" "读取 .claude/AGENTS.md，列出当前可用的 skills 和 agents"
EOF
