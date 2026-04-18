---
description: "方案执行：按计划实施 + TDD + 构建修复循环"
---

# /phase-execute — 方案执行

读取经过校验的方案和实现计划，开始执行。

## 执行流程

1. **加载计划**：从 `.claude/plans/` 读取最新通过校验的计划
2. **创建分支**：`git checkout -b feat/xxx`
3. **逐步实现**（executing-plans 模式）：
   对计划中的每个步骤：
   a. TDD 开发（tdd-workflow）
   b. 构建检查 → 失败则 build-fix
   c. 调试（systematic-debugging，如遇 bug）
   d. TaskUpdate 标记完成
4. **独立步骤并行**：subagent-driven-development 模式
5. **中间提交**：每完成一个逻辑单元执行 prp-commit

## 异常处理

- 构建失败 → build-fix → 重试（3次）
- 测试失败 → systematic-debugging → 修复
- 3次失败 → BLOCKED，跳过继续

## 自动化接口

输出 `PHASE_EXECUTE_DONE` 或 `PHASE_EXECUTE_BLOCKED`。
