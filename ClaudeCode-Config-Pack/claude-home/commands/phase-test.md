---
description: "阶段4：测试 — 单元测试 + E2E + 安全测试 + 回归"
---

# /phase-test — 测试

对当前变更执行全面测试。

## 执行流程

1. **单元测试**：运行项目测试套件
   ```bash
   npm test || pytest || cargo test || go test ./...
   ```
2. **覆盖率检查**：目标 80%+，不足则补充测试
3. **E2E 测试**（如有 Playwright 配置）：
   - 启动 Agent(subagent_type: "e2e-runner") 执行关键用户流程
4. **安全快扫**：
   - 检查硬编码密钥
   - 检查 SQL 注入风险
   - 检查 XSS 漏洞
5. **回归检查**：确保已有功能不受影响

## 自动化接口

输出测试结果摘要 + `PHASE_TEST_DONE` 或 `PHASE_TEST_FAILED`。
