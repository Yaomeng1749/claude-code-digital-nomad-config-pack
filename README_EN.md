<div align="center">

# Claude Code Project-Level Config Pack

**A portable, project-scoped configuration folder for Claude Code**

A project-deployable Claude Code workspace pack for research, software delivery, solution design, code review, testing, and defensive security auditing.

[中文](README.md) · [Quick Start](#quick-start) · [Phase Automation Skills](#phase-automation-skills) · [Security Notes](#security-notes)

</div>

---

## What This Is

This is a **project-level** Claude Code configuration pack — "your project is your workspace": skills, agents, commands, plugins, rules, and engineering standards are bundled into the project repository so new members get a consistent AI development environment without any global setup.

Key features:
- **Project-scoped**: does not affect global `~/.claude`, configured via environment variable or `--parent-dir`
- **Zero global pollution**: all config lives in project's `.claude/` directory
- **Team consistency**: every member gets identical skills and agents

The configuration includes:

- skills: domain workflows for research, engineering, security, and automation
- agents: specialized definitions for review, architecture, testing, security, and build repair
- commands: Claude Code slash-command workflow documents
- plugins: Claude Code plugin marketplace/cache compatibility content
- rules/hooks/scripts: engineering rules, automation hooks, and helper scripts
- mcp-configs: common MCP configuration templates

The public repository excludes local runtime state: login credentials, tokens, sessions, history, sqlite databases, logs, and `settings.local.json`.

## Quick Start

### Option 1: Environment Variable (Recommended)

```bash
export CLAUDE_CONFIG_DIR=/path/to/your/project
claude
```

### Option 2: Command Line Flag

```bash
cd /path/to/your/project
claude --parent-dir .
```

### Option 3: Initialize Project Config

```bash
cd claude-code-digital-nomad-config-pack/ClaudeCode-Config-Pack
bash install.sh
```

The install script creates a `.claude/` directory in the project root and copies the configuration files.

Verify the configuration is active:

```text
Read .claude/AGENTS.md and list the available skills, agents, and commands.
```

## Phase Automation Skills

These skills split automation into explicit stages. Each stage can be called directly, or chained by `phase-auto`.

### Six Software Delivery Phases

| Skill | Goal | Main Actions |
|---|---|---|
| `phase-research` | Requirement understanding | Search current and external implementations, read project context, check docs, question requirements, produce a research report |
| `phase-plan` | Planning and design | Produce PRD, implementation plan, acceptance criteria, test strategy, risk list, and diagrams when useful |
| `phase-implement` | Implementation | Execute the plan with TDD, small changes, targeted checks, and build/test repair |
| `phase-test` | Test validation | Run unit, integration, E2E, coverage, regression, and lightweight security checks |
| `phase-review` | Code review | Review quality, security, language-specific risks, and optionally run multi-model review |
| `phase-ship` | Delivery | Run final verification, prepare commits, write PR summaries, test plans, and branch handoff notes |

### Four Solution / Non-Code Delivery Phases

| Skill | Goal | Main Actions |
|---|---|---|
| `phase-design` | Solution design | Turn a broad direction into candidate solutions using research, first-principles filtering, architecture review, and PRD drafting |
| `phase-validate` | Solution validation | Validate security, architecture, quality gates, assumptions, and optional multi-model adversarial review |
| `phase-execute` | Solution execution | Break a validated plan into verifiable units and execute with TDD, build repair, and systematic debugging |
| `phase-verify` | Post-execution verification | Run final code review, security review, E2E checks, multi-model review, and PR preparation |

### Orchestrator

`phase-auto` selects the route automatically:

```text
Software delivery: phase-research -> phase-plan -> phase-implement -> phase-test -> phase-review -> phase-ship
Solution design:  phase-design -> phase-validate -> phase-execute -> phase-verify
```

## Other Capabilities

### Research And Paper Automation

- `research-lit`: literature review and related work synthesis
- `novelty-check`: novelty checking against prior work
- `research-refine`: turn vague ideas into implementable methods
- `experiment-plan`: ablation matrices, metrics, protocols, and run order
- `result-to-claim`: map experimental results to defensible claims
- `paper-plan` / `paper-write` / `paper-compile`: plan, draft, and compile papers
- `auto-review-loop`: iterative external-review-style improvement loops

### Superpowers Workflows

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

### Engineering And Security

- Review: `code-reviewer`, `typescript-reviewer`, `python-reviewer`, `java-reviewer`
- Build repair: `build-error-resolver`, `go-build-resolver`, `rust-build-resolver`
- Architecture: `architect`, `planner`, `tech-lead-orchestrator`
- Testing: `qa-test-agent`, `e2e-runner`
- Security: `security-reviewer`, `security-review`, `security-scan`, `full-security-pentest`
- Simplification and loops: `simplify`, `loop`

## Repository Layout

```text
claude-code-digital-nomad-config-pack/
├── .claude/                    # Project-level config (generated by install.sh)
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
│   ├── install.sh             # Project-local initialization script
│   ├── MANIFEST.md
│   └── claude-home/           # Configuration source files
├── NOTICE.md
├── SECURITY.md
├── README.md
└── README_EN.md
```

## Requirements

Base requirements:

- Claude Code CLI
- macOS or Linux shell environment
- `bash`
- `rsync`
- `git`

Recommended tools:

- `gh` for GitHub workflows
- `rg` for fast search
- `tmux` / `cmux` for long-running multi-agent work
- `pnpm` / `bun` / `uv`
- Docker
- Playwright
- Poppler / LaTeX / Pandoc for PDF and paper workflows

## Security Notes

Project-level configuration isolation benefits:

- Does not affect global `~/.claude`
- All files are inside the project directory — auditable and reversible
- No local state files included

Before using, inspect:

1. `.claude/AGENTS.md`
2. `.claude/settings.json` (if present)
3. `.claude/hooks/`
4. `.claude/scripts/`

Use security-related skills only for authorized defensive testing.

## FAQ

### Will this affect my global Claude Code setup?

No. Project-level configuration is completely isolated and does not modify `~/.claude` or any global state.

### How do I share config with my team?

Commit the config to the project repository. Team members clone and run `bash install.sh` to sync.

### Why project-level instead of global?

- New members don't need separate setup — clone and go
- Different projects can have different skills and agents
- Teams can unify AI assistance behavior standards
- Config is version-controlled with full change history

### Is this an official plugin?

No. This is an unofficial configuration bundle that includes content from, or inspired by, multiple open and public workflow sources. Follow the relevant upstream licenses and usage boundaries.
