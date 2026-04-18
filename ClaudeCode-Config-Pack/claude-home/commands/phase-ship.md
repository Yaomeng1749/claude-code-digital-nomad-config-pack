---
description: "阶段6：部署发布 — commit + PR + 最终验证"
---

# /phase-ship — 部署发布

## 执行流程

1. **最终验证**（verification-before-completion 模式）：
   - 确认所有测试通过
   - 确认无未提交的变更
   - 确认分支与 base 同步
2. **提交**：prp-commit 模式，自动生成 commit message
3. **创建 PR**：prp-pr 模式，包含 Summary + Test Plan
4. **分支收尾**：finishing-a-development-branch 检查

## 自动化接口

输出 PR URL + `PHASE_SHIP_DONE`。
