---
description: "Simplify code, plans, architecture, or workflow while preserving verified behavior"
---

# /simplify

Use the `simplify` skill on $ARGUMENTS.

## Operating Rules

1. Define the behavior or requirement that must remain unchanged.
2. Find unnecessary complexity, duplication, coupling, or premature abstraction.
3. Make the smallest safe simplification.
4. Verify with tests, typecheck, lint, build, or a focused manual check.
5. Report what changed, what stayed the same, and what was verified.

If $ARGUMENTS is empty, inspect the current task context and simplify the active implementation or plan.
