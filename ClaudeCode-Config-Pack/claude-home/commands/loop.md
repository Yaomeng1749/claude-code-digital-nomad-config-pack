---
description: "Run a bounded autonomous loop with status updates, stop conditions, and verification"
---

# /loop

Use the `loop` skill on $ARGUMENTS.

## Input Shape

Accept natural language such as:

```text
/loop every 5 minutes until tests pass
/loop 5 rounds to improve this implementation
/loop monitor training and stop on NaN
```

## Required Behavior

1. Infer objective, cadence, maximum rounds, stop conditions, and verification signal.
2. If any value is missing, use conservative defaults.
3. Execute one round at a time.
4. After each round, output `LOOP_CONTINUE`, `LOOP_PASS`, `LOOP_BLOCKED`, or `LOOP_STOP`.
5. Stop on repeated identical failure, security risk, destructive action, or scope drift.

Do not run unbounded loops.
