# Claude Code 数字游民配置包

这个包用于把 Claude Code 工作台配置迁移到其他电脑或新环境。

## 本次补全

已按《Claude Code 自动化工作流指南》补全自动化 workflow surface：

- Superpowers 自动触发 skills：`brainstorming`, `writing-plans`, `executing-plans`, `test-driven-development`, `systematic-debugging`, `dispatching-parallel-agents`, `verification-before-completion`, `requesting-code-review`, `receiving-code-review`, `finishing-a-development-branch`, `using-git-worktrees`, `subagent-driven-development`
- 自动化入口：`/simplify`, `/loop`
- Superpowers 兼容入口：`/brainstorm`, `/write-plan`, `/execute-plan`
- 阶段化工作流已同时提供 command 和 skill：`phase-research`, `phase-plan`, `phase-implement`, `phase-test`, `phase-review`, `phase-ship`, `phase-design`, `phase-validate`, `phase-execute`, `phase-verify`, `phase-auto`

## 阶段化自动化 Skills

软件开发 6 阶段：

- `phase-research`：需求理解和技术调研，搜索已有实现、读项目上下文、查文档、质疑需求，输出研究报告。
- `phase-plan`：规划设计，把调研结果转成 PRD、实现计划、验收标准、风险清单和必要的架构图。
- `phase-implement`：编码实现，按计划执行 TDD、小步实现、构建修复和语言特定模式。
- `phase-test`：测试验证，运行单元、集成、E2E、覆盖率、回归和轻量安全检查。
- `phase-review`：代码审查，覆盖通用质量、安全、语言专项和可选多模型交叉验证。
- `phase-ship`：交付发布，做最终验证、提交、PR 描述、Test Plan 和分支收尾。

方案/非开发 4 阶段：

- `phase-design`：方案设计，从模糊方向生成候选方案，结合调研、第一性原理过滤、架构评估和 PRD。
- `phase-validate`：方案校验，对安全、架构、质量门禁、假设和多模型对抗审查做落地前验证。
- `phase-execute`：方案执行，把通过校验的方案拆成可验证单元，按 TDD、构建修复、系统调试推进。
- `phase-verify`：执行后校验，做最终代码审查、安全审查、E2E、多模型复核和 PR 准备。

编排入口：

- `phase-auto`：自动判断走软件开发 6 阶段还是方案 4 阶段，并串联执行。

## 包含内容

- `CLAUDE.md`, `AGENTS.md`, `settings.json`
- 全局 `skills/`, `agents/`, `commands/`, `rules/`, `hooks/`, `scripts/`
- Claude Code 插件配置与缓存：`plugins/`
- 兼容其他 agent 工具的子配置：`.agents/`, `.codex/`
- MCP 配置模板：`mcp-configs/`

未包含内容：

- 登录态、token、auth 文件
- 历史对话、session、telemetry、日志、sqlite 状态库
- 项目工作区代码和本地知识库内容

## 一键部署

全局安装会合并写入目标机器的 `~/.claude`：

```bash
cd ClaudeCode-Config-Pack
bash install.sh
```

脚本会合并写入 `~/.claude`，不会删除目标电脑已有的登录态。安装前会在目标机器生成 `~/.claude-config-backup-时间戳` 备份。

如果只想在单个项目里试用，不想修改全局 `~/.claude`：

```bash
cd ClaudeCode-Config-Pack
bash install.sh --scope project --project-dir /path/to/your/project
```

项目级安装会把配置写入目标项目的 `.claude/`，并在项目根目录创建或追加 `CLAUDE.md` 入口说明。若项目已有 `CLAUDE.md`，脚本会先生成 `CLAUDE.md.backup-时间戳`。

## 给 AI 的一键部署提示词

把这个目录给目标电脑上的 AI 后，可以直接发：

```text
请部署这个 Claude Code 配置包：
1. 进入 ClaudeCode-Config-Pack 目录。
2. 执行 bash install.sh。
3. 检查 ~/.claude/CLAUDE.md、~/.claude/skills、~/.claude/agents、~/.claude/plugins 是否存在。
4. 检查配置文件里是否还有 __HOME__ 绝对路径；如果有，把它替换成当前用户的 $HOME。
5. 不要复制或覆盖任何 auth/token/session/history/log/sqlite 文件。
6. 最后告诉我安装路径、备份路径、还缺哪些依赖。
```

项目级安装提示词：

```text
请把这个 Claude Code 配置包安装到当前项目级别：
1. 进入 ClaudeCode-Config-Pack 目录。
2. 执行 bash install.sh --scope project --project-dir 当前项目根目录。
3. 检查 当前项目/.claude/AGENTS.md、skills、agents、commands、plugins 是否存在。
4. 检查当前项目根目录 CLAUDE.md 是否包含读取 .claude/ 的入口说明。
5. 不要修改全局 ~/.claude，不要复制或覆盖任何 auth/token/session/history/log/sqlite 文件。
6. 最后告诉我项目安装路径、备份路径、以及如何在该项目内验证。
```

## 依赖要求

基础依赖：

- Claude Code CLI 已安装并能启动
- `bash`, `rsync`, `perl`, `git`, `curl`
- Node.js 20+，建议同时有 `npm` 和 `npx`
- Python 3.10+
- `rg`/ripgrep，建议安装

常用可选依赖：

- `gh`：GitHub 操作
- `tmux`：多 agent/长任务工作流
- `pnpm`, `bun`, `uv`：不同项目/skill 可能用到
- Docker Desktop 或 Docker Engine：容器项目
- Playwright 浏览器：E2E/UI 检查
- Poppler、LaTeX、Pandoc：PDF/论文相关 skill

需要目标机自行登录或配置的服务：

- Claude Code 账号登录
- GitHub CLI 登录：`gh auth login`
- Notion、Feishu/Lark、OpenAI、Anthropic、Semantic Scholar 等外部服务的 API key

## 注意

全局 `CLAUDE.md` 不要求自动写入任何知识库。包里仍保留知识库相关 skill 文件，只有显式调用相应 skill 时才会使用。
