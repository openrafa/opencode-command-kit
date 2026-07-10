# 设计原则

> 语言：[English](design-principles.md) · [中文](design-principles.zh-CN.md)

本套件中的命令应：

- 命令不绑定单一 provider（设计上 provider 无关，但不是放之四海皆准的「通用模板」）。
- 在真正需要时才假设 `gh` / GitHub。
- 把项目约定放在 `AGENTS.md`。
- 保持示例可编辑、可脱敏。

详见英文版与套件入口的从零安装指南。
