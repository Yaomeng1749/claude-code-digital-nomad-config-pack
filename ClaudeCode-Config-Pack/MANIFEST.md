# Manifest

Generated from `__HOME__/.claude`.

Included:

- `CLAUDE.md`
- `AGENTS.md`
- `README.md`
- `PLUGIN_SCHEMA_NOTES.md`
- `plugin.json`
- `marketplace.json`
- `settings.json`
- `skills/`
- `agents/`
- `plugins/`
- `commands/`
- `rules/`
- `hooks/`
- `scripts/`
- `mcp-configs/`
- `.agents/`
- `.codex/`
- Superpowers automation skills copied from plugin cache
- Added automation skills: `simplify`, `loop`
- Added command shims: `simplify`, `loop`, `brainstorm`, `write-plan`, `execute-plan`
- Added phase automation skills: `phase-research`, `phase-plan`, `phase-implement`, `phase-test`, `phase-review`, `phase-ship`, `phase-design`, `phase-validate`, `phase-execute`, `phase-verify`, `phase-auto`

Installer support:

- Global install to `~/.claude`
- Project-level install to `<project>/.claude` via `bash install.sh --scope project --project-dir <project>`
- Project entry shim in `<project>/CLAUDE.md`

Excluded:

- auth files
- local settings
- project transcripts
- session history
- telemetry
- logs
- sqlite databases
- `.git/`
- `.DS_Store`
