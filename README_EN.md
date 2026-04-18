<div align="center">

# Claude Code Automation Config Pack

**A portable global skills / agents / plugins bundle for Claude Code**

An integrated Claude Code workspace for academic research, software engineering, solution design, code review, automation, and defensive security auditing.

[中文](README.md) · [Install](#quick-install) · [Capability Map](#capability-map) · [Security Notes](#security-notes)

</div>

---

## What This Is

This repository publishes a portable Claude Code configuration pack. Its goal is to turn repeatable AI workflows from ad-hoc prompts into reusable **skills, agents, commands, plugins, rules, hooks, and scripts**.

It combines several families of capabilities:

| Area | Purpose |
|---|---|
| Academic research automation | ARIS-inspired research workflows: literature review, novelty checking, experiment planning, paper writing, review loops |
| Everything Claude Code | Agents, skills, commands, hooks, rules, continuous learning, and engineering workflows |
| Superpowers-style workflows | Stronger context management, task decomposition, verification, and execution discipline |
| Defensive security tooling | Security review, pentest checklists, secret-leak patterns, and configuration-risk detection |
| Software development automation | Staged workflows from requirement understanding to implementation, testing, review, and delivery |
| Solution design automation | PRD/PRP, architecture planning, experiment roadmaps, and documentation workflows |

> This is not an official Anthropic, ARIS, Everything Claude Code, or Superpowers project. It is a personal/team-oriented configuration bundle for Claude Code environment migration.

## Quick Install

Clone this repository:

```bash
git clone https://github.com/Yaomeng1749/claude-code-automation-config-pack.git
cd claude-code-automation-config-pack
```

Verify the archive:

```bash
shasum -a 256 -c SHA256SUMS
```

Unpack and install:

```bash
unzip dist/ClaudeCode-Config-Pack.zip
cd ClaudeCode-Config-Pack
bash install.sh
```

The installer will:

- Back up your current `~/.claude`
- Merge `skills/`, `agents/`, `commands/`, `plugins/`, `rules/`, `hooks/`, and scripts
- Rewrite the public `__HOME__` placeholder to the current machine's `$HOME`
- Avoid copying local auth, sessions, history, sqlite databases, and logs

After installation, restart Claude Code and run:

```text
Read ~/.claude/CLAUDE.md and list the available skills, agents, and commands.
```

## Capability Map

### 0. Automation Workflow Guide Coverage

This release fills the workflow surfaces that were referenced by `Claude Code 自动化工作流指南.md` but were missing from the distributable pack:

- Superpowers auto-trigger skills: `brainstorming`, `writing-plans`, `executing-plans`, `test-driven-development`, `systematic-debugging`, `dispatching-parallel-agents`, `verification-before-completion`, `requesting-code-review`, `receiving-code-review`, `finishing-a-development-branch`, `using-git-worktrees`, `subagent-driven-development`
- Hand-crafted automation skills and commands: `simplify` / `/simplify`, `loop` / `/loop`
- Legacy compatibility entries: `/brainstorm`, `/write-plan`, `/execute-plan`
- Existing staged automation commands remain included: `/phase-research`, `/phase-plan`, `/phase-implement`, `/phase-test`, `/phase-review`, `/phase-ship`, `/phase-design`, `/phase-validate`, `/phase-execute`, `/phase-verify`, `/phase-auto`

After installation, the main configuration surface includes roughly 198 skills, 88 commands, and 42 agents. The public release zip still excludes login state, local runtime state, and `settings.local.json`.

### 1. Research And Paper Automation

Useful for academic workflows, experiment planning, and paper writing:

- `research-lit`: literature review and related work synthesis
- `novelty-check`: novelty checking against prior work
- `research-refine`: turn vague ideas into implementable methods
- `experiment-plan`: ablation matrices, metrics, protocols, and run order
- `result-to-claim`: map experimental results to defensible claims
- `paper-plan` / `paper-write` / `paper-compile`: plan, draft, and compile papers
- `auto-review-loop`: iterative external-review-style improvement loops

### 2. Staged Software Development

The development lifecycle is split into explicit phases:

- Requirement understanding: search-first, docs, context gathering
- Planning and design: plan, PRD/PRP, architecture decomposition
- Implementation: phase-implement, multi-execute, worker/agent collaboration
- Verification: TDD, verify, quality-gate, E2E
- Review: code-review, security-review, language-specific reviewers
- Delivery and learning: update-docs, save-session, checkpoint

### 3. Specialized Agents

The bundle includes dedicated subagents for:

- Review: `code-reviewer`, `typescript-reviewer`, `python-reviewer`, `java-reviewer`
- Build fixes: `build-error-resolver`, `go-build-resolver`, `rust-build-resolver`
- Architecture: `architect`, `planner`, `tech-lead-orchestrator`
- Security: `security-reviewer`
- Testing: `qa-test-agent`, `e2e-runner`
- Performance: `performance-optimizer`
- Open source workflows: `opensource-forker`, `opensource-packager`

### 4. Defensive Security And Audit Workflows

For authorized defensive security testing:

- API key / token / secret leak checks
- `.env`, Docker, and CI/CD configuration review
- Web security checklists: XSS, SQL injection, CSRF, path traversal, auth bypass
- Dependency and supply-chain risk hints
- Pentest finding logs and remediation tracking templates

### 5. Automation Hooks And Engineering Discipline

Claude Code hook and script surfaces include:

- Command logging and cost tracking
- Quality gates and build-finished notifications
- Git push and commit-quality reminders
- Documentation write warnings
- Security scan wrappers
- Session start, compact, and save-session helpers

## Repository Layout

```text
dist/
  ClaudeCode-Config-Pack.zip     # Installable config archive
SHA256SUMS                       # Archive checksum
README.md                        # Chinese README
README_EN.md                     # English README
NOTICE.md                        # Attribution and disclaimer
SECURITY.md                      # Security notes
```

Main archive layout:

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

## Requirements

Base requirements:

- Claude Code CLI
- macOS or Linux shell environment
- `bash`
- `rsync`
- `perl`
- `git`
- Node.js 20+, ideally with `npm` / `npx`
- Python 3.10+

Recommended tools:

- `gh` for GitHub workflows
- `rg` for fast code search
- `tmux` / `cmux` for long-running multi-agent work
- `pnpm` / `bun` / `uv`
- Docker
- Playwright
- Poppler / LaTeX / Pandoc for PDF and paper workflows

## Security Notes

The public archive has been cleaned before publication:

- No Claude Code login state
- No `auth.json`
- No sessions, history, telemetry, sqlite databases, or logs
- Local `settings.local.json` removed
- Local absolute paths replaced with `__HOME__`, then rewritten during installation

Still, this is a powerful automation bundle. Before installing:

1. Inspect `CLAUDE.md`, `settings.json`, `hooks/`, and `scripts/`
2. Make sure you trust the hooks and scripts
3. Start without production credentials
4. Use security-related skills only for authorized defensive testing

## FAQ

### Will this overwrite my existing Claude Code setup?

The installer backs up your current `~/.claude` to `~/.claude-config-backup-<timestamp>` before merging the new configuration.

### Does this include API keys?

It should not. The public archive excludes auth, sessions, history, sqlite databases, logs, and local settings. You should still inspect the package before use.

### Is this an official plugin?

No. This is a personal configuration bundle. Some parts are derived from or inspired by ARIS, Everything Claude Code, Superpowers, and defensive security tooling. Follow each upstream project's license and usage boundaries.

## Who This Is For

- Developers who want Claude Code to behave like a durable engineering workspace
- Researchers who want research, experiments, implementation, and paper writing in one flow
- Teams building reusable AI development workflows
- Users who need stronger code review, testing, documentation, and security automation

## Current Release

```text
dist/ClaudeCode-Config-Pack.zip
```

Latest update:

- 2026-04-18: added the Superpowers skills, `simplify`, `loop`, and compatibility slash commands referenced by the automation workflow guide, then refreshed the release archive checksum.

Verify with:

```bash
shasum -a 256 -c SHA256SUMS
```
