# OpenCode Command Kit

[English](README.md) · [中文](README.zh-CN.md)

OpenCode **slash commands** and a small **agent** persona. Part of the RAFA stack: mostly adapted from upstream, with a few RAFA-original commands. Install into `~/.config/opencode/`; no live provider config included.

**Suite hub:** [opencode-methodology](https://github.com/openrafa/opencode-methodology) → full path: [Install from scratch](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.md).

## Attribution

| Kind | Upstream |
| --- | --- |
| **Adapted from** (11 commands) | [waybarrios/opencode-power-pack](https://github.com/waybarrios/opencode-power-pack) (MIT) |
| Skill lineage behind that port | [anthropics/skills](https://github.com/anthropics/skills), [anthropics/claude-code](https://github.com/anthropics/claude-code) |
| Written for this kit | `commit`, `commit-push-pr`, `clean_gone`, `simplify` |

Details: [`docs/attribution.md`](docs/attribution.md) · [中文](docs/attribution.zh-CN.md).

## Getting started

1. Install [OpenCode](https://opencode.ai). Optional: [OMOS](https://github.com/code-yeongyu/oh-my-openagent) via `bunx oh-my-openagent install`.
2. Fastest path — bootstrap the whole suite, then come back here:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/openrafa/RAFA/main/get-started.sh)
```

Or install just this kit:

```bash
git clone https://github.com/openrafa/opencode-command-kit.git
cd opencode-command-kit
# skim docs/command-catalog.md and docs/attribution.md
bash scripts/install.sh --dry-run
bash scripts/install.sh
# → ~/.config/opencode/commands/ and ~/.config/opencode/agents/
```

3. Reload OpenCode. Try `/get-started`, `/code-review`, `/feature-dev`, `/agents-md-improver`, or `/commit`.
4. Keep team conventions in repo-root **`AGENTS.md`** only.

Custom target: `bash scripts/install.sh --target /path/to/opencode-config` (see [`examples/install-layout.md`](examples/install-layout.md)).

## What lands on disk

```text
~/.config/opencode/
├── commands/     # 16 slash-command markdown files
└── agents/       # ponytail.md (optional persona)
```

The installer does **not** write `opencode.json`, install plugins, or touch providers. Skills install separately into `~/.agents/skills/` (see the wiki / writing skill repos).

## Contents

- `commands/` — 16 OpenCode slash commands, including `/get-started` (RAFA stack bootstrap)
- `agents/ponytail.md` — RAFA-adapted agent persona
- `docs/command-catalog.md` — grouping and intent
- `docs/attribution.md` — provenance ([中文](docs/attribution.zh-CN.md))

## Safety

Review command text before use. You own your OpenCode configuration and secrets.

## License & credit

MIT — Copyright (c) 2026 [Cyame](https://github.com/Cyame). See [`LICENSE`](LICENSE).
Upstream command lineage: [waybarrios/opencode-power-pack](https://github.com/waybarrios/opencode-power-pack).
