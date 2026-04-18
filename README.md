<div align="center">

# Claude Code 自动化配置包

**一个面向 Claude Code 的全局 skills / agents / plugins 配置包**

把学术研究、软件工程、方案设计、代码审查、自动化执行和防御式安全审计整合到一个可迁移的 Claude Code 工作台中。

[English](README_EN.md) · [安装](#快速安装) · [能力地图](#能力地图) · [安全说明](#安全说明)

</div>

---

## 这是什么

这是一个 Claude Code 配置包，目标是把常用的 AI 工程工作流从“临时 prompt”沉淀成可复用的 **skills、agents、commands、plugins 和 hooks**。

它综合整理了几类能力：

| 方向 | 作用 |
|---|---|
| 学术研究自动化 | 借鉴 ARIS 风格的研究流程：文献、查新、实验计划、论文、复审 |
| Everything Claude Code | agents、skills、commands、hooks、rules、持续学习和工程工作流 |
| Superpowers | 更稳定的上下文管理、任务拆解、验证和执行习惯 |
| 防御式安全工具 | 安全审计、渗透测试检查清单、密钥泄露模式、配置风险识别 |
| 软件开发自动化 | 从需求理解、方案设计、实现、测试、审查到交付的阶段化 skills |
| 方案设计自动化 | PRD/PRP、架构设计、实验计划、路线图和文档生成流程 |

> 这个仓库不是 Anthropic、ARIS、Everything Claude Code 或 Superpowers 的官方项目。它是一个面向个人/团队 Claude Code 环境迁移的配置组合包。

## 快速安装

下载本仓库中的配置包：

```bash
git clone https://github.com/Yaomeng1749/claude-code-automation-config-pack.git
cd claude-code-automation-config-pack
```

校验压缩包：

```bash
shasum -a 256 -c SHA256SUMS
```

解压并安装：

```bash
unzip dist/ClaudeCode-Config-Pack.zip
cd ClaudeCode-Config-Pack
bash install.sh
```

安装脚本会：

- 备份当前 `~/.claude`
- 合并安装 `skills/`、`agents/`、`commands/`、`plugins/`、`rules/`、`hooks/`
- 把公开包中的 `__HOME__` 占位符改写成当前机器的 `$HOME`
- 不复制 `auth.json`、session、history、sqlite、日志等本机状态文件

安装后重启 Claude Code，然后让 Claude Code 执行一次：

```text
请读取 ~/.claude/CLAUDE.md，并列出当前可用的 skills、agents、commands。
```

## 能力地图

### 0. 自动化工作流指南补全

本版已对照《Claude Code 自动化工作流指南》补齐之前没有打进配置包的自动化入口：

- Superpowers 自动触发 skills：`brainstorming`、`writing-plans`、`executing-plans`、`test-driven-development`、`systematic-debugging`、`dispatching-parallel-agents`、`verification-before-completion`、`requesting-code-review`、`receiving-code-review`、`finishing-a-development-branch`、`using-git-worktrees`、`subagent-driven-development`
- 手搓自动化 skills 和命令：`simplify` / `/simplify`、`loop` / `/loop`
- 兼容旧入口：`/brainstorm`、`/write-plan`、`/execute-plan`
- 阶段化自动化命令继续保留：`/phase-research`、`/phase-plan`、`/phase-implement`、`/phase-test`、`/phase-review`、`/phase-ship`、`/phase-design`、`/phase-validate`、`/phase-execute`、`/phase-verify`、`/phase-auto`

安装后的主配置面包含约 198 个 skills、88 个 commands、42 个 agents。公开发布 zip 仍然移除了登录态、本机状态和 `settings.local.json`。

### 1. 研究与论文自动化

适合学术研究、论文写作、实验设计、结果分析：

- `research-lit`：文献调研和相关工作整理
- `novelty-check`：查新和已有工作对比
- `research-refine`：把模糊 idea 打磨成可执行方法
- `experiment-plan`：实验矩阵、消融、评估协议
- `result-to-claim`：判断结果支持什么 claim
- `paper-plan` / `paper-write` / `paper-compile`：论文规划、写作、编译
- `auto-review-loop`：多轮外部评审式改进

### 2. 软件开发阶段化工作流

把开发过程拆成清晰阶段，减少“边写边想”的不稳定性：

- 需求理解：search-first、docs、上下文收集
- 规划设计：plan、PRD/PRP、架构拆解
- 实现执行：phase-implement、multi-execute、worker/agent 协作
- 测试验证：tdd、verify、quality-gate、e2e
- 代码审查：code-review、security-review、language reviewers
- 交付沉淀：update-docs、save-session、checkpoint

### 3. 专业 agents

包含多类专用 subagents：

- 代码审查：`code-reviewer`、`typescript-reviewer`、`python-reviewer`、`java-reviewer`
- 构建修复：`build-error-resolver`、`go-build-resolver`、`rust-build-resolver`
- 架构方案：`architect`、`planner`、`tech-lead-orchestrator`
- 安全：`security-reviewer`
- 测试：`qa-test-agent`、`e2e-runner`
- 性能：`performance-optimizer`
- 开源发布：`opensource-forker`、`opensource-packager`

### 4. 防御式安全与网安检查

面向合法授权场景下的安全审计：

- API key / token / secret 泄露检查
- `.env`、Docker、CI/CD 配置风险检查
- Web 安全 checklist：XSS、SQL 注入、CSRF、路径穿越、鉴权绕过
- 依赖漏洞和供应链风险提示
- 渗透测试发现记录和修复追踪模板

### 5. 自动化 hooks 与工程习惯

包含用于 Claude Code 的 hooks 和脚本：

- 命令日志和成本追踪
- 质量门禁和构建完成通知
- Git push / commit 质量提醒
- 文档文件写入提醒
- 安全扫描包装器
- session start / compact / save-session 辅助

## 目录结构

```text
dist/
  ClaudeCode-Config-Pack.zip     # 可安装配置包
SHA256SUMS                       # 压缩包校验值
README.md                        # 中文说明
README_EN.md                     # English README
NOTICE.md                        # 来源与免责声明
SECURITY.md                      # 安全发布说明
```

压缩包内部主要结构：

```text
ClaudeCode-Config-Pack/
  install.sh
  README.md
  MANIFEST.md
  claude-home/
    CLAUDE.md
    AGENTS.md
    skills/
    agents/
    commands/
    plugins/
    rules/
    hooks/
    scripts/
    mcp-configs/
```

## 依赖要求

基础依赖：

- Claude Code CLI
- macOS / Linux shell 环境
- `bash`
- `rsync`
- `perl`
- `git`
- Node.js 20+，建议有 `npm` / `npx`
- Python 3.10+

推荐依赖：

- `gh`：GitHub 操作
- `rg`：高速搜索
- `tmux` / `cmux`：多 agent 长任务
- `pnpm` / `bun` / `uv`
- Docker
- Playwright
- Poppler / LaTeX / Pandoc：论文和 PDF 工作流

## 安全说明

公开发布版已做基础清理：

- 不包含 Claude Code 登录态
- 不包含 `auth.json`
- 不包含 session、history、telemetry、sqlite、日志
- 移除了本机 `settings.local.json`
- 将本机绝对路径替换为 `__HOME__`，安装时自动改写成当前用户目录

但它仍然是一个能力较强的自动化配置包。安装前建议：

1. 先解压检查 `CLAUDE.md`、`settings.json`、`hooks/`、`scripts/`
2. 确认你信任其中的 hooks 和 scripts
3. 在新机器上先用普通权限运行，不要直接接入生产凭据
4. 对安全/网安相关 skill 只用于合法授权的防御性测试

## 常见问题

### 会覆盖我原来的 Claude Code 配置吗？

安装脚本会先备份当前 `~/.claude` 到 `~/.claude-config-backup-时间戳`，然后合并复制配置。

### 这个包包含 API key 吗？

不应包含。公开发布版不包含 auth、session、history、sqlite、日志和本机 local settings。请仍然在使用前自行检查。

### 这是官方插件吗？

不是。这是一个个人整理的配置组合包，部分能力来自或受启发于 ARIS、Everything Claude Code、Superpowers 和安全工具链。请遵循各上游项目的许可证和使用边界。

## 适合谁

- 想把 Claude Code 从聊天工具升级成长期工程工作台的人
- 做研究、论文、实验、代码实现一体化流程的人
- 想沉淀团队 AI 开发流程的人
- 需要更强代码审查、测试、文档和安全自动化的人

## 版本

当前发布包：

```text
dist/ClaudeCode-Config-Pack.zip
```

最近更新：

- 2026-04-18：补齐自动化工作流指南中的 Superpowers skills、`simplify`、`loop` 和兼容 slash commands，并刷新发布包校验值。

校验：

```bash
shasum -a 256 -c SHA256SUMS
```
