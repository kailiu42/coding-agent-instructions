---
title: AI coding agent instructions
version: 1.0.0
keywords: README, instructions, coding-agents
---

# AI Coding Agent Instructions

语言：[English](README.md) | 中文

这是给 AI coding agent 使用的规则文档库。人类维护者可以将它接入自己的项目，用来统一代码风格、Git 提交、调试流程等规则。

## 如何使用

在目标项目的 [`AGENTS.md`](AGENTS.md) 中引用本仓库的 [`index.md`](index.md)：

```text
Refers to `/path/to/coding-agent-instructions/index.md` for additional instructions.

Don't read all the instructions at once. Instead read the index.md first, and
refer to the links to each detail instructions only when necessary. Use the
yaml heading for meta information of each markdown file.
```

### 直接让你的 agent 读取这个仓库

将本仓库 clone 到本地，然后在目标项目的 [`AGENTS.md`](AGENTS.md) 中指向本地 clone 目录。

### 加入你的仓库内

可以创建 git submodule 指向这个规则文档库：

```bash
git submodule add https://github.com/kailiu42/coding-agent-instructions .instructions
```

也可以链接到你的仓库内：

```bash
ln -s /path/to/coding-agent-instructions .instructions
```

使用这种方式时，将提示词中的路径指向 `.instructions/index.md` 即可。

除 git submodule 方式外，建议将 `.instructions` 目录加入 [`.gitignore`](.gitignore)，避免提交到你的仓库中。

### 如果你使用我的 [sandboxed-agents](https://github.com/kailiu42/sandboxed-agents)

在 `~/.config/sandboxed-agents/common.conf` 中添加：

```bash
USER_BINDS+=(
  # Instructions
  --ro-bind-try "/path/to/coding-agent-instructions" "$WORKDIR/.instructions"
)
```

然后将提示词中的路径指向 `.instructions/index.md`。

同样建议将 `.instructions` 目录加入 [`.gitignore`](.gitignore)，避免提交到你的仓库中。

## 仓库内容

- [`README.md`](README.md) 文件是人类阅读入口。

- [`index.md`](index.md) 是 AI agent 的入口，包含所有领域的索引和链接。

- [`AGENTS.md`](AGENTS.md) 包含如何使用 AI agent 管理本仓库的说明。

- 各个目录下是各个领域的指令。

## 规则组织方式

请阅读 [`AGENTS.md`](AGENTS.md) 文件，了解如何维护规则文档库。

## 规则要求

请阅读 [`AGENTS.md`](AGENTS.md) 文件，了解对规则的要求和格式规范。

