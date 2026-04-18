---
description: "方案校验：安全评估 + 多模型对抗审查 + 质量门禁"
---

# /phase-validate — 方案校验（多模型交叉验证）

读取最新方案文件，执行多维度校验。

## 执行流程

### 1. 安全评估
启动 security-reviewer agent 对方案中的安全设计进行评估。

### 2. 多模型对抗审查（Santa Loop 模式）

**Reviewer A (Claude Opus)**：架构 agent 独立评估方案完整性、可扩展性
**Reviewer B (外部模型)**：
```bash
command -v codex >/dev/null 2>&1 && echo "codex"
command -v gemini >/dev/null 2>&1 && echo "gemini"
```
- 有 codex（方案审查，非代码 diff）：
  ```bash
  cd <project_dir> && echo "<方案内容摘要+审查指令>" | codex exec "Review this proposal for completeness, risks, and feasibility"
  ```
  如果方案涉及代码变更，也可用 `codex review --uncommitted` 审查代码部分
- 有 gemini → `gemini -p "..." -m gemini-2.5-pro`
- 都没有 → 两个独立 Claude Agent（上下文隔离）

**收敛规则**：
- 两者都 PASS → 校验通过
- 任一 FAIL → 列出分歧点，自动修正方案，重新校验（最多3轮）

### 3. 五步算法审计（elon-musk-perspective）
对方案执行马斯克五步算法逆向检查：
- [ ] **需求附人名**：每条需求是否有明确的提出者和理由？有无「因为竞品有所以加的」？
- [ ] **删除检验**：方案中有无可以直接删掉而不影响核心价值的模块？（如果没删过任何东西，说明没认真想）
- [ ] **白痴指数**：方案复杂度 / 最简可行方案 ≤ 3？超过就要解释为什么
- [ ] **顺序正确**：是否在简化之前就开始优化或自动化？
- [ ] **假约束识别**：哪些约束是真的技术限制，哪些只是「一直都这么做」？

### 4. 质量门禁
- 方案完整性：是否覆盖所有需求
- 可测试性：每个功能是否有验收标准
- 风险识别：是否列出了主要风险和缓解策略

## 输出

```
VALIDATION: [PASS / FAIL]
Reviewer A (Claude):  [PASS/FAIL]
Reviewer B (外部):    [PASS/FAIL]
交叉一致: N 项 | 分歧: N 项
迭代次数: N/3
```

## 自动化接口

输出 `PHASE_VALIDATE_PASS` 或 `PHASE_VALIDATE_FAIL`。
