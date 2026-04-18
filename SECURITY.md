# Security Notes

This repository publishes a Claude Code configuration archive. Because such archives can contain powerful hooks, scripts, and automation workflows, review the package before installation.

## Public Archive Cleanup

The published archive is prepared as a public build:

- `auth.json` is not included.
- Session history, transcript state, sqlite databases, telemetry, and logs are not included.
- `settings.local.json` is removed.
- Local absolute paths are replaced with `__HOME__` and rewritten by `install.sh`.

## Before Installing

Inspect:

- `ClaudeCode-Config-Pack/claude-home/CLAUDE.md`
- `ClaudeCode-Config-Pack/claude-home/settings.json`
- `ClaudeCode-Config-Pack/claude-home/hooks/`
- `ClaudeCode-Config-Pack/claude-home/scripts/`
- `ClaudeCode-Config-Pack/claude-home/skills/`

Install first in a non-production environment if you are unsure.

## Reporting Issues

If you find a secret, unsafe default, or dangerous automation behavior in the public package, open an issue or submit a pull request with the risky file path and a short explanation.

Do not post real credentials in issues.
