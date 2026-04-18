---
description: "阶段3：编码实现 — TDD 开发 + 按计划执行 + 构建修复"
---

# /phase-implement — 编码实现

读取 `.claude/plans/` 中最新的实现计划，逐步执行。

## 执行流程

1. **读取计划**：从 `.claude/plans/` 加载计划文件
2. **TDD 循环**（对每个步骤）：
   a. 写测试（RED）
   b. 实现代码（GREEN）
   c. 重构（IMPROVE）
   d. 构建检查 — 失败则自动调用 build-fix
3. **语言特定模式**：自动检测语言，加载对应 patterns skill
4. **独立步骤并行**：无依赖的步骤启动并行 subagent
5. **每步完成后**：TaskUpdate 标记完成

## 异常处理

- 构建失败 → build-fix → 重试（最多3次）
- 测试失败 → systematic-debugging → 修复 → 重试
- 3次失败 → 标记该步骤为 BLOCKED，继续下一步

## 自动化接口

完成后输出 `PHASE_IMPLEMENT_DONE` 标记。
