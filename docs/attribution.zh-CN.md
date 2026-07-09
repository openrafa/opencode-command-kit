# 归属说明

> 语言：[English](attribution.md) · [中文](attribution.zh-CN.md)

本套件是 **面向 OpenCode 的命令 / agent 包**。它不是某个上游仓库的逐字节 fork，但大量 slash commands **衍生自** 社区与 Anthropic skill 移植。

## 主要上游（请突出致谢）

| 来源 | 角色 | 许可 / 说明 |
| --- | --- | --- |
| [waybarrios/opencode-power-pack](https://github.com/waybarrios/opencode-power-pack) | **11 个命令的主要衍生来源** | MIT — 再分发时保留声明 |
| [anthropics/skills](https://github.com/anthropics/skills) | power-pack 背后若干 skill 原文（如 `mcp-builder`、`skill-creator`） | 见上游 LICENSE |
| [anthropics/claude-code](https://github.com/anthropics/claude-code) 及相关 Anthropic 插件 | power-pack 引用的工作流谱系 | 见上游 LICENSE |
| [obra/superpowers](https://github.com/obra/superpowers) | power-pack 引用的插件加载模式 | 见上游 LICENSE |

相对 power-pack，RAFA 侧改动包括：OpenCode 原生表述、**仅 `AGENTS.md`** 的项目规则指引，以及 power-pack 没有的本地 git / 简化命令。

## 上游衍生命令

来自 / 改编自 [opencode-power-pack](https://github.com/waybarrios/opencode-power-pack)：

- `agents-md-improver.md`
- `agents-md-revise.md`
- `code-architect.md`
- `code-explorer.md`
- `code-review.md`
- `code-reviewer.md`
- `feature-dev.md`
- `frontend-design.md`
- `mcp-builder.md`
- `security-review.md`
- `skill-creator.md`

## 本套件原创的 OpenCode 移植

- `clean_gone.md`
- `commit.md`
- `commit-push-pr.md`
- `simplify.md`

## Agent

- `agents/ponytail.md` — 本套件维护的可移植极简 persona。除非后续补充上游声明，否则按 RAFA 维护处理。

再发布衍生文件时请保留上游声明。
