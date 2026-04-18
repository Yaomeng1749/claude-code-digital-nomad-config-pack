---
description: "方案设计：头脑风暴 + 市场调研 + 架构评估 + PRD"
---

# /phase-design — 方案设计

接收 $ARGUMENTS 作为方案方向。

## 执行流程

1. **头脑风暴**（brainstorming 模式）：多角度发散，生成 3-5 个备选方案
2. **市场/竞品调研**（market-research + deep-research）：搜索已有方案和竞品
3. **第一性原理过滤**（elon-musk-perspective）：
   - 对每个备选方案计算白痴指数：方案总复杂度 / 核心价值所需最小复杂度
   - 垂直整合判断：哪些外部依赖的溢价过高，值得自建？哪些应该用现成方案？
   - 五步算法全流程：质疑需求 → 删除冗余 → 简化 → 加速 → 最后才自动化
   - 标注每个方案的「假设清单」——哪些是物理/技术硬约束，哪些只是行业惯例？
4. **架构评估**：启动 architect agent 评估技术可行性
5. **PRD 输出**：prp-prd 模式生成需求文档
6. **写入文件**：保存到 `.claude/plans/design-{date}.md`

## 自动化接口

输出 `PHASE_DESIGN_DONE` + 方案文件路径。
