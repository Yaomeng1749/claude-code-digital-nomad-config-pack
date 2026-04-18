---
description: "执行后校验：代码审查 + 安全渗透 + E2E + 多模型交叉验证 + PR"
---

# /phase-verify — 执行后校验（多模型交叉验证）

对已完成的实现做最终校验，通过后自动创建 PR。

## 执行流程

### 1. 代码审查（并行 3 个 Agent）
- Agent A：code-reviewer (通用质量)
- Agent B：语言专项 reviewer
- Agent C：security-reviewer (安全)

### 2. 多模型交叉验证（Santa Loop）
- Claude Opus 审查结果 vs 外部模型审查结果
- 有 codex：`cd <project_dir> && codex review --base main`（审查相对于 main 的所有变更）
- 有 gemini：`gemini -p "..." -m gemini-2.5-pro`
- 两者都 PASS → 继续
- 任一 FAIL → 修复循环（最多3轮）

### 3. E2E 测试
启动 e2e-runner agent 执行关键用户流程。

### 4. 最终验证
- verification-before-completion：确认所有检查通过
- finishing-a-development-branch：分支收尾

### 5. 发布
- prp-commit：最终提交
- prp-pr：创建 PR（含 Summary + Test Plan）

## 输出

```
FINAL VERDICT: [PASS / FAIL]
Code Review:    [PASS/FAIL]
Security:       [PASS/FAIL]
Cross-Model:    [PASS/FAIL] (Claude vs {外部模型})
E2E Tests:      [PASS/FAIL]
PR: {url}
```

## 自动化接口

输出 `PHASE_VERIFY_PASS` + PR URL 或 `PHASE_VERIFY_FAIL`。
