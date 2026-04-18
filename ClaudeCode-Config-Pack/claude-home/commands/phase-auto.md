---
description: "全自动化工作流 — 从需求到 PR，无需人工介入"
---

# /phase-auto — 全自动化工作流

接收 $ARGUMENTS 作为完整需求描述。自动串联所有阶段，无需人工监控。

## 工作模式

根据需求类型自动选择路径：

**软件开发路径**（检测到代码/开发/修复/功能/重构等关键词）：
```
phase-research → phase-plan → phase-implement → phase-test → phase-review → phase-ship
```

**方案路径**（检测到方案/设计/规划/调研等关键词）：
```
phase-design → phase-validate → phase-execute → phase-verify
```

## 执行规则

1. **每个阶段输出标记**：`PHASE_XXX_DONE` 或 `PHASE_XXX_FAIL`
2. **失败处理**：
   - 阶段内重试最多 3 次
   - 3 次失败后跳过并记录，继续下一阶段
   - 校验/审查阶段失败 → 回退到上一个实现阶段修复
3. **多模型交叉验证**：phase-validate 和 phase-verify 自动使用 Santa Loop
4. **上下文管理**：每个阶段完成后执行 strategic-compact 压缩上下文
5. **日志**：全过程 TaskCreate/TaskUpdate 追踪

## 自动化链

```
[需求输入]
    ↓
[阶段检测] → 软件开发? / 方案设计?
    ↓
[阶段1] → 输出标记 → [阶段2] → ... → [最终阶段]
    ↓
[结果报告]
  - 总耗时
  - 每阶段状态 (DONE/FAIL/SKIP)
  - PR URL (如有)
  - 发现的问题清单
```

## 使用方式

```bash
# 软件开发
/phase-auto 给 Open_REN4 的登录页面添加手机号验证码登录功能

# 方案设计
/phase-auto 设计一个 AI 驱动的内容审核系统方案

# 自动判断
/phase-auto 修复 #123 issue 中描述的分页 bug
```

## 完全无人值守要求

运行前确保：
- `--dangerously-skip-permissions` 模式（或已配置 allowedTools）
- Git 已配置（可 commit/push）
- 项目可构建（npm/pip/cargo 等依赖已装）
- 如需多模型验证：安装 codex CLI 或 gemini CLI
