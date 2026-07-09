# Attribution

> Language: [English](attribution.md) · [中文](attribution.zh-CN.md)

This kit is an **OpenCode-adapted command/agent bundle**. It is **not** a
byte-for-byte fork of a single upstream repo, but a large share of the slash
commands are **derived from** community and Anthropic skill ports.

## Primary upstream (highlight)

| Source | Role | License / notes |
| --- | --- | --- |
| [waybarrios/opencode-power-pack](https://github.com/waybarrios/opencode-power-pack) | **Main derivation** for 11 commands | MIT — keep notices when redistributing |
| [anthropics/skills](https://github.com/anthropics/skills) | Upstream skill text behind several power-pack ports (`mcp-builder`, `skill-creator`, …) | See upstream LICENSE |
| [anthropics/claude-code](https://github.com/anthropics/claude-code) / related Anthropic plugins | Original workflow lineage referenced by power-pack | See upstream LICENSE |
| [obra/superpowers](https://github.com/obra/superpowers) | Plugin-loader patterns referenced by power-pack | See upstream LICENSE |

RAFA changes relative to power-pack include OpenCode-native wording, **`AGENTS.md`-only**
project-rules guidance (no alternate legacy rule filenames), and local git /
simplification commands that are not part of power-pack.

## Upstream-derived commands

From / adapted after [opencode-power-pack](https://github.com/waybarrios/opencode-power-pack):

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

## Local OpenCode ports (original to this kit)

- `clean_gone.md`
- `commit.md`
- `commit-push-pr.md`
- `simplify.md`

## Agent

- `agents/ponytail.md` — portable minimalist persona maintained in this kit.
  Treat as RAFA-maintained unless an upstream notice is added later.

Keep upstream notices when publishing derived files.
