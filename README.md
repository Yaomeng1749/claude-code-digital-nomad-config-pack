<div align="center">

# Claude Code 数字游民配置包

**面向 Claude Code 的可迁移数字游民 AI 工作台配置文件夹**

把研究、软件开发、方案设计、代码审查、测试验证和防御式安全审计整理成一套可跨设备复制的 Claude Code 工作台配置。

[English](README_EN.md) · [快速安装](#快速安装) · [阶段化自动化-skills](#阶段化自动化-skills) · [安全说明](#安全说明)

</div>

---

## 这是什么

这是一个 Claude Code 配置分发包，定位是“数字游民 AI 工作台”：适合经常在多台电脑、临时开发机、云主机或新环境之间切换的人，把常用的 AI workflow、skills、agents、commands、plugins 和规则一次性带走。

仓库直接包含可安装文件夹 `ClaudeCode-Config-Pack/`，不再把配置藏在压缩包里，便于浏览、审计、fork、diff 和二次维护。

配置内容包括：

- skills：领域知识、自动化流程、研究/工程/安全工作流
- agents：代码审查、架构、测试、安全、构建修复等专用 agent 定义
- commands：Claude Code slash command 工作流文档
- plugins：Claude Code 插件 marketplace/cache 兼容内容
- rules/hooks/scripts：工程规则、自动化 hooks、辅助脚本
- mcp-configs：常用 MCP 配置模板

公开仓库已清理本机状态，不包含登录态、token、session、history、sqlite、日志或 `settings.local.json`。

## 快速安装

### 全局安装

```bash
git clone https://github.com/Yaomeng1749/claude-code-digital-nomad-config-pack.git
cd claude-code-digital-nomad-config-pack/ClaudeCode-Config-Pack
bash install.sh
```

安装脚本会：

- 备份当前 `~/.claude` 到 `~/.claude-config-backup-<timestamp>`
- 合并安装 `skills/`、`agents/`、`commands/`、`plugins/`、`rules/`、`hooks/`、`scripts/`
- 把公开包中的 `__HOME__` 占位符改写成当前机器的 `$HOME`
- 跳过 auth、session、history、sqlite、日志等本机状态文件

安装后重启 Claude Code，然后让 Claude Code 读取配置：

```text
请读取 ~/.claude/AGENTS.md，并列出当前可用的 skills、agents、commands。
```

### 项目级安装

如果不想把配置写入全局 `~/.claude`，可以只安装到某个项目目录：

```bash
git clone https://github.com/Yaomeng1749/claude-code-digital-nomad-config-pack.git
cd claude-code-digital-nomad-config-pack/ClaudeCode-Config-Pack
bash install.sh --scope project --project-dir /path/to/your/project
```

项目级安装会：

- 把配置安装到 `/path/to/your/project/.claude/`
- 在项目根目录创建或追加 `CLAUDE.md` 入口说明
- 如果项目已有 `CLAUDE.md`，先生成 `CLAUDE.md.backup-<timestamp>`
- 不修改全局 `~/.claude`
- 不复制 auth、session、history、sqlite、日志等本机状态

安装后从该项目根目录打开 Claude Code，并让它读取项目说明：

```text
请读取当前项目的 CLAUDE.md，并列出 .claude/ 下的 project-local skills、agents、commands。
```

## 阶段化自动化 Skills

这组 skills 把自动化流程拆成独立阶段。每个阶段既可以单独调用，也可以由 `phase-auto` 串联。

### 软件开发 6 阶段

| Skill | 目标 | 主要动作 |
|---|---|---|
| `phase-research` | 需求理解 | 搜索当前项目和外部实现，读取项目上下文，查文档，质疑需求，输出研究报告 |
| `phase-plan` | 规划设计 | 生成 PRD、实现计划、验收标准、测试策略、风险清单和必要架构图 |
| `phase-implement` | 编码实现 | 按计划 TDD，小步实现，运行针对性检查，修复构建/测试失败 |
| `phase-test` | 测试验证 | 运行单元、集成、E2E、覆盖率、回归和轻量安全检查 |
| `phase-review` | 代码审查 | 做通用质量、安全、语言专项和可选多模型交叉审查 |
| `phase-ship` | 交付发布 | 最终验证、提交整理、PR 描述、Test Plan、分支收尾 |

### 方案/非开发 4 阶段

| Skill | 目标 | 主要动作 |
|---|---|---|
| `phase-design` | 方案设计 | 从模糊方向生成候选方案，结合调研、第一性原理过滤、架构评估和 PRD |
| `phase-validate` | 方案校验 | 做安全、架构、质量门禁、假设审计和多模型对抗审查 |
| `phase-execute` | 方案执行 | 把通过校验的方案拆成可验证单元，按 TDD、构建修复、系统调试推进 |
| `phase-verify` | 执行后校验 | 做最终代码审查、安全审查、E2E、多模型复核和 PR 准备 |

### 编排入口

`phase-auto` 会根据请求自动选择路径：

```text
软件开发: phase-research -> phase-plan -> phase-implement -> phase-test -> phase-review -> phase-ship
方案设计: phase-design -> phase-validate -> phase-execute -> phase-verify
```

## 其他能力地图

### 研究与论文自动化

- `research-lit`：文献调研和相关工作整理
- `novelty-check`：查新和已有工作对比
- `research-refine`：把模糊 idea 打磨成可执行方法
- `experiment-plan`：实验矩阵、消融、评估协议
- `result-to-claim`：判断结果支持什么 claim
- `paper-plan` / `paper-write` / `paper-compile`：论文规划、写作、编译
- `auto-review-loop`：多轮外部评审式改进

### Superpowers 工作流

- `brainstorming`
- `writing-plans`
- `executing-plans`
- `test-driven-development`
- `systematic-debugging`
- `dispatching-parallel-agents`
- `verification-before-completion`
- `requesting-code-review`
- `receiving-code-review`
- `finishing-a-development-branch`
- `using-git-worktrees`
- `subagent-driven-development`

### 工程与安全

- 代码审查：`code-reviewer`、`typescript-reviewer`、`python-reviewer`、`java-reviewer`
- 构建修复：`build-error-resolver`、`go-build-resolver`、`rust-build-resolver`
- 架构方案：`architect`、`planner`、`tech-lead-orchestrator`
- 测试验证：`qa-test-agent`、`e2e-runner`
- 安全审计：`security-reviewer`、`security-review`、`security-scan`、`full-security-pentest`
- 简化和循环：`simplify`、`loop`

## 目录结构

```text
ClaudeCode-Config-Pack/
  install.sh
  README.md
  MANIFEST.md
  claude-home/
    AGENTS.md
    CLAUDE.md
    skills/
    agents/
    commands/
    plugins/
    rules/
    hooks/
    scripts/
    mcp-configs/
NOTICE.md
SECURITY.md
README.md
README_EN.md
```

## 依赖要求

基础依赖：

- Claude Code CLI
- macOS 或 Linux shell 环境
- `bash`
- `rsync`
- `perl`
- `git`
- Node.js 20+
- Python 3.10+

推荐依赖：

- `gh`：GitHub 操作
- `rg`：高速搜索
- `tmux` / `cmux`：多 agent 长任务
- `pnpm` / `bun` / `uv`
- Docker
- Playwright
- Poppler / LaTeX / Pandoc：PDF 和论文工作流

## 安全说明

公开仓库已做基础清理：

- 不包含 Claude Code 登录态
- 不包含 `auth.json`
- 不包含 session、history、telemetry、sqlite、日志
- 不包含 `settings.local.json`
- 本机绝对路径已替换为 `__HOME__`，安装时会改写成目标机器的用户目录

安装前建议检查：

1. `ClaudeCode-Config-Pack/claude-home/AGENTS.md`
2. `ClaudeCode-Config-Pack/claude-home/settings.json`
3. `ClaudeCode-Config-Pack/claude-home/hooks/`
4. `ClaudeCode-Config-Pack/claude-home/scripts/`

安全和网安相关 skills 只应用于合法授权的防御性测试。

## 常见问题

### 会覆盖已有 Claude Code 配置吗？

默认全局安装会先备份当前 `~/.claude`，然后合并复制配置。项目级安装只写入目标项目的 `.claude/`，并备份项目根目录已有的 `CLAUDE.md`。

### 为什么仓库里是文件夹而不是 zip？

文件夹更容易审计、diff、fork 和按需修改。需要压缩包时，可以自行在仓库根目录执行：

```bash
zip -qry ClaudeCode-Config-Pack.zip ClaudeCode-Config-Pack
```

### 这是官方插件吗？

不是。这是一个非官方配置集成包，包含来自或受启发于多个开源/公开工作流的配置内容。使用时请遵循相关上游项目的许可证和使用边界。
