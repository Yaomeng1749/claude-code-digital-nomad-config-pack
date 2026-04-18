---
description: "阶段5：代码审查 — 通用审查 + 语言专项 + 安全审查（多模型交叉验证）"
---

# /phase-review — 代码审查（含多模型交叉验证）

对当前变更执行多层审查，采用 ARIS/Santa 模式的多模型交叉验证。

## 执行流程

### Layer 1：自动化审查（并行）

启动 3 个并行 Agent：
1. **Agent A (Claude Opus)**：通用代码审查 — code-reviewer agent
2. **Agent B (Claude Opus)**：安全审查 — security-reviewer agent  
3. **Agent C (语言专项)**：根据项目语言选择对应 reviewer agent

### Layer 2：多模型交叉验证（Santa Loop 模式）

检测可用的外部模型 CLI：
```bash
command -v codex >/dev/null 2>&1 && echo "codex"
command -v gemini >/dev/null 2>&1 && echo "gemini"
```

如果有 codex（优先）：
- **Reviewer D (GPT-5.4)**：
  ```bash
  # 审查最新 commit
  cd <project_dir> && codex review --commit HEAD
  # 或审查相对于 base 分支的所有变更
  cd <project_dir> && codex review --base main
  # 或审查未提交的变更
  cd <project_dir> && codex review --uncommitted
  ```
- 注意：必须在 git 项目目录内执行，codex 会自动读取 diff 并输出审查意见

如果有 gemini（次选）：
- `gemini -p "Review the following diff for bugs, security issues..." -m gemini-2.5-pro`

**收敛判定**：
- 对比 Claude 审查结果和外部模型审查结果
- 两者都 PASS → 审查通过
- 任一 FAIL → 合并 issues，进入修复循环（最多3轮）

如果无外部模型：
- 用 2 个独立 Claude Agent（不同 subagent_type）做上下文隔离审查
- 记录 WARNING：未达到真正的模型多样性

### Layer 3：结果汇总

```
REVIEW VERDICT: [PASS / FAIL]
  Agent A (通用):     [PASS/FAIL] — N issues
  Agent B (安全):     [PASS/FAIL] — N issues  
  Agent C (语言专项): [PASS/FAIL] — N issues
  Agent D (外部模型): [PASS/FAIL] — N issues
  
  交叉一致: N 项 | 仅内部发现: N 项 | 仅外部发现: N 项
```

## 自动化接口

输出 `PHASE_REVIEW_PASS` 或 `PHASE_REVIEW_FAIL`。
