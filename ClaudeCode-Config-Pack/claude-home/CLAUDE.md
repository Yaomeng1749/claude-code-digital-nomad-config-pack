# 项目级 Agent 规则

本配置包为项目级配置，通过 `CLAUDE_CONFIG_DIR` 环境变量或 `--parent-dir` 参数使用。
所有配置、skills、agents 均位于本项目的 `.claude/` 目录下，不影响全局 Claude Code 配置。

## 工具调用优先级

**CLI 优先，MCP 兜底**：所有工具调用优先使用 CLI 命令（如 `gh`、`curl`、`git` 等），只有 CLI 确实无法完成时才使用 MCP 工具。

| 场景 | 优先使用 | 兜底方案 |
|------|----------|----------|
| GitHub 操作 | `gh` CLI | MCP GitHub 工具 |
| 网页内容获取 | `curl` / `wget` | MCP WebFetch |
| 文件搜索 | `Glob` / `Grep` 内置工具 | MCP 搜索 |
| 代码搜索 | `gh search code` | MCP GitHub search |

## 项目上下文规则

- 优先读取项目内的开发规范、踩坑记录、ADR、runbook 和 README
- 不要假设目标机器存在固定的个人路径
- 所有路径均为项目相对路径，不使用全局绝对路径

## 知识库使用

不要自动写入任何知识库。只有用户显式要求保存、编译、查询知识库时，才使用相关 knowledge skills。
