# Security Notes

This repository publishes a project-level Claude Code configuration. Because such configurations can contain hooks, scripts, and automation workflows, review the package before use.

## Project-Level Isolation

This configuration is designed for **project-level deployment**:

- Does not affect global `~/.claude` or any system-wide Claude Code settings
- All files are contained within the project directory
- Configuration is version-controlled and auditable
- Easy to rollback by reverting to a previous commit

## Public Archive Cleanup

The published archive is prepared as a public build:

- `auth.json` is not included
- Session history, transcript state, sqlite databases, telemetry, and logs are not included
- `settings.local.json` is removed
- No global absolute paths — this is a project-relative configuration

## Before Using

Inspect the following in your project:

- `.claude/CLAUDE.md`
- `.claude/AGENTS.md`
- `.claude/settings.json` (if present)
- `.claude/hooks/`
- `.claude/scripts/`
- `.claude/skills/`

Test in a non-production environment first if you are unsure.

## Reporting Issues

If you find a secret, unsafe default, or dangerous automation behavior in the configuration, open an issue or submit a pull request with the file path and a short explanation.

Do not post real credentials in issues.
