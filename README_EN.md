<div align="center">

# Claude Code Digital Nomad Config Pack

**A portable digital-nomad AI workspace configuration folder for Claude Code**

A browsable Claude Code workspace pack for research, software delivery, solution design, code review, testing, and defensive security auditing across multiple machines.

[中文](README.md) · [Quick Install](#quick-install) · [Phase Automation Skills](#phase-automation-skills) · [Security Notes](#security-notes)

</div>

---

## What This Is

This repository distributes a Claude Code configuration pack designed as a digital nomad AI workspace: a portable setup for people who regularly move between laptops, temporary machines, cloud hosts, and fresh environments while keeping the same skills, agents, commands, plugins, and rules.

The installable package is committed directly as the `ClaudeCode-Config-Pack/` folder instead of being hidden inside a zip archive, so it can be inspected, audited, forked, diffed, and maintained more easily.

The configuration includes:

- skills: domain workflows for research, engineering, security, and automation
- agents: specialized definitions for review, architecture, testing, security, and build repair
- commands: Claude Code slash-command workflow documents
- plugins: Claude Code plugin marketplace/cache compatibility content
- rules/hooks/scripts: engineering rules, automation hooks, and helper scripts
- mcp-configs: common MCP configuration templates

The public repository excludes local runtime state: login credentials, tokens, sessions, history, sqlite databases, logs, and `settings.local.json`.

## Quick Install

### Global Install

```bash
git clone https://github.com/Yaomeng1749/claude-code-digital-nomad-config-pack.git
cd claude-code-digital-nomad-config-pack/ClaudeCode-Config-Pack
bash install.sh
```

The installer will:

- back up the current `~/.claude` to `~/.claude-config-backup-<timestamp>`
- merge `skills/`, `agents/`, `commands/`, `plugins/`, `rules/`, `hooks/`, and `scripts/`
- rewrite the public `__HOME__` placeholder to the target machine’s `$HOME`
- skip auth, sessions, history, sqlite databases, logs, and other local state files

After installation, restart Claude Code and ask it to read the configuration:

```text
Read ~/.claude/AGENTS.md and list the available skills, agents, and commands.
```

### Project-Level Install

If you do not want to write into global `~/.claude`, install the pack into a single project:

```bash
git clone https://github.com/Yaomeng1749/claude-code-digital-nomad-config-pack.git
cd claude-code-digital-nomad-config-pack/ClaudeCode-Config-Pack
bash install.sh --scope project --project-dir /path/to/your/project
```

Project-level install will:

- install the pack into `/path/to/your/project/.claude/`
- create or append a project-root `CLAUDE.md` entry
- back up an existing `CLAUDE.md` as `CLAUDE.md.backup-<timestamp>`
- leave global `~/.claude` untouched
- skip auth, sessions, history, sqlite databases, logs, and other local runtime state

After installation, open Claude Code from that project root and ask it to read the project entry:

```text
Read this project's CLAUDE.md and list project-local skills, agents, and commands under .claude/.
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
Solution design:   phase-design -> phase-validate -> phase-execute -> phase-verify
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

## Requirements

Base requirements:

- Claude Code CLI
- macOS or Linux shell environment
- `bash`
- `rsync`
- `perl`
- `git`
- Node.js 20+
- Python 3.10+

Recommended tools:

- `gh` for GitHub workflows
- `rg` for fast search
- `tmux` / `cmux` for long-running multi-agent work
- `pnpm` / `bun` / `uv`
- Docker
- Playwright
- Poppler / LaTeX / Pandoc for PDF and paper workflows

## Security Notes

The public repository has been cleaned:

- no Claude Code login state
- no `auth.json`
- no sessions, history, telemetry, sqlite databases, or logs
- no `settings.local.json`
- local absolute paths are replaced with `__HOME__` and rewritten during installation

Before installing, inspect:

1. `ClaudeCode-Config-Pack/claude-home/AGENTS.md`
2. `ClaudeCode-Config-Pack/claude-home/settings.json`
3. `ClaudeCode-Config-Pack/claude-home/hooks/`
4. `ClaudeCode-Config-Pack/claude-home/scripts/`

Use security-related skills only for authorized defensive testing.

## FAQ

### Will this overwrite an existing Claude Code setup?

Global install backs up the current `~/.claude` before merging the new configuration. Project-level install writes only to the target project's `.claude/` directory and backs up an existing project-root `CLAUDE.md`.

### Why is the package a folder instead of a zip?

A folder is easier to audit, diff, fork, and customize. If an archive is needed, run this from the repository root:

```bash
zip -qry ClaudeCode-Config-Pack.zip ClaudeCode-Config-Pack
```

### Is this an official plugin?

No. This is an unofficial configuration bundle that includes content from, or inspired by, multiple open and public workflow sources. Follow the relevant upstream licenses and usage boundaries.
