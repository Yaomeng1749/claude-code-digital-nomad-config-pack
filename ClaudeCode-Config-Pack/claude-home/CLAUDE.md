# 全局 Agent 规则

## 工具调用优先级

**CLI 优先，MCP 兜底**：所有工具调用优先使用 CLI 命令（如 `gh`、`curl`、`git` 等），只有 CLI 确实无法完成时才使用 MCP 工具。

| 场景 | 优先使用 | 兜底方案 |
|------|----------|----------|
| GitHub 操作 | `gh` CLI | MCP GitHub 工具 |
| 网页内容获取 | `curl` / `wget` | MCP WebFetch |
| 文件搜索 | `Glob` / `Grep` 内置工具 | MCP 搜索 |
| 代码搜索 | `gh search code` | MCP GitHub search |

## 知识库使用

不要自动写入任何知识库。只有用户显式要求保存、编译、查询知识库时，才使用相关 knowledge skills。

如果项目本身有开发规范、踩坑记录、ADR、runbook 或 README，优先读取项目内文档；不要假设目标机器存在固定的个人路径。
