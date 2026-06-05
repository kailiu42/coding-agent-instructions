---
title: Repository Guidelines
version: 1.0.0
keywords: agents, repository-guidelines, ai-coding-agents
---

# Repository Guidelines

## Scope

- 本文件只记录仓库级协作规则；目录索引、文件清单和内容说明以规则索引为准，不在这里重复。

## Rule Discovery

- 不要一次性读取所有规则文件；先读规则索引，再按任务需要读取具体规则。

## Markdown Rules

- 每个 Markdown 文件必须包含 YAML frontmatter。
- YAML frontmatter 至少应包含 `title`、`version`、`keywords`。
- 来自外部的文档、specification、standard 必须在 frontmatter 中包含 `source:`，并填写原始链接。
- 规则文档应保持短小、单一职责；不要把索引信息复制到规则正文中。

## 如何添加新内容

### 添加新的领域

- 在仓库根目录下建立新的目录，使用合适的命名。目录下的结构需遵循 `index.md` + 具体规则文件的模式。
- 然后在顶层 `index.md` 中添加新领域的索引条目。

### 在已有领域中添加新的规则

- 在领域对应的目录下建立新的 Markdown 文件，命名应简洁明了，反映规则内容。
- Markdown 文件内容应遵循 Markdown Rules 中的要求。
- 在领域的 `index.md` 中添加新规则的索引条目。

## Runtime/Tooling Preferences

- 本仓库没有应用运行时、包管理器、构建系统、linter、formatter 或 test runner。
- Shell 脚本保持 POSIX `sh` 风格。

## Testing & QA

- 文档变更后检查 frontmatter、链接、标题层级。
- 提交信息必须遵守 Conventional Commits、78 字符换行和 Signed-off-by 要求。
- 提交前后使用仓库提供的提交信息校验脚本验证结果。

