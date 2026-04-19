<div align="center">

# Claude Code 项目级配置包

**面向 Claude Code 的项目级可迁移配置文件夹**

将研究、软件开发、方案设计、代码审查、测试验证和防御式安全审计整理成一套可部署在任意项目内的 Claude Code 工作台配置。

[English](README_EN.md) · [快速使用](#快速使用) · [阶段化自动化-skills](#阶段化自动化-skills) · [安全说明](#安全说明)

</div>

---

## 这是什么

这是一个 **项目级** Claude Code 配置分发包，设计理念是"项目即工作台"：把 skills、agents、commands、plugins、rules 和工程规范打包进项目仓库，新成员 clone 后即可拥有统一的 AI 开发环境，无需单独配置全局 Claude Code。

核心特点：
- **项目级配置**：不影响全局 `~/.claude`，配置通过环境变量或 `--parent-dir` 指定
- **零全局污染**：所有配置都在项目 `.claude/` 目录内，不修改用户主目录
- **团队一致**：每位成员获得相同的 skills 和 agents，确保 AI 辅助行为统一

配置内容包括：

- skills：领域知识、自动化流程、研究/工程/安全工作流
- agents：代码审查、架构、测试、安全、构建修复等专用 agent 定义
- commands：Claude Code slash command 工作流文档
- plugins：Claude Code 插件 marketplace/cache 兼容内容
- rules/hooks/scripts：工程规则、自动化 hooks、辅助脚本
- mcp-configs：常用 MCP 配置模板

公开仓库已清理本机状态，不包含登录态、token、session、history、sqlite、日志或 `settings.local.json`。

## 快速使用

### 方式一：环境变量（推荐）

```bash
export CLAUDE_CONFIG_DIR=/path/to/your/project
claude
```

### 方式二：命令行参数

```bash
cd /path/to/your/project
claude --parent-dir .
```

### 方式三：初始化项目配置

```bash
cd claude-code-digital-nomad-config-pack/ClaudeCode-Config-Pack
bash install.sh
```

安装脚本会在项目根目录创建 `.claude/` 目录并复制配置。

使用前验证配置是否生效：

```text
读取 .claude/AGENTS.md，并列出当前可用的 skills、agents、commands。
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
claude-code-digital-nomad-config-pack/
├── .claude/                    # 项目级配置（由 install.sh 生成）
│   ├── AGENTS.md
│   ├── CLAUDE.md
│   ├── skills/
│   ├── agents/
│   ├── commands/
│   ├── plugins/
│   ├── rules/
│   ├── hooks/
│   ├── scripts/
│   └── mcp-configs/
├── ClaudeCode-Config-Pack/
│   ├── install.sh             # 项目级初始化脚本
│   ├── MANIFEST.md
│   └── claude-home/           # 配置源文件
├── NOTICE.md
├── SECURITY.md
├── README.md
└── README_EN.md
```

## 依赖要求

基础依赖：

- Claude Code CLI
- macOS 或 Linux shell 环境
- `bash`
- `rsync`
- `git`

推荐依赖：

- `gh`：GitHub 操作
- `rg`：高速搜索
- `tmux` / `cmux`：多 agent 长任务
- `pnpm` / `bun` / `uv`
- Docker
- Playwright
- Poppler / LaTeX / Pandoc：PDF 和论文工作流

## 安全说明

项目级配置的隔离优势：

- 不影响全局 `~/.claude` 配置
- 所有文件在项目目录内，可审计、可回滚
- 不包含任何本机状态文件

使用前建议检查：

1. `.claude/AGENTS.md`
2. `.claude/settings.json`（如果存在）
3. `.claude/hooks/`
4. `.claude/scripts/`

安全和网安相关 skills 只应用于合法授权的防御性测试。

## 常见问题

### 会影响全局 Claude Code 配置吗？

不会。项目级配置完全隔离，不修改 `~/.claude` 或任何全局状态。

### 如何团队共享配置？

将配置 commit 到项目仓库，团队成员 clone 后运行 `bash install.sh` 即可同步配置。

### 为什么用项目级配置而不是全局？

- 新成员无需单独配置，clone 后即可使用
- 不同项目可以用不同的 skills 和 agents 配置
- 团队可以统一 AI 辅助行为规范
- 配置随项目版本管理，可追踪变更历史

### 这是官方插件吗？

不是。这是一个非官方配置集成包，包含来自或受启发于多个开源/公开工作流的配置内容。使用时请遵循相关上游项目的许可证和使用边界。
