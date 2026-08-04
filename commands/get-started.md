---
description: Initialize the RAFA agent stack (opencode profiles, pi, omp, oh-my-openagents, shared ~/.agents/skills) from the openrafa repos. Use when the user asks to bootstrap, initialize, or set up the RAFA / OpenCode Methodology Suite, or says "get started" with the suite.
---

# Get Started — RAFA Stack Bootstrap

Bootstrap the full RAFA solution on this machine: shared skills, command kit, skill runtime, and optional orchestration, then verify every layer landed.

## What this installs

| Layer | Lands at | Source |
| --- | --- | --- |
| Slash commands + agent personas | `~/.config/opencode/{commands,agents}` | openrafa/opencode-command-kit |
| Wiki skills (21 skills) | `~/.agents/skills/wiki*` | openrafa/opencode-obsidian-wiki |
| Writing skills (humanizer, humanizer-zh) | `~/.agents/skills/humanizer*` | openrafa/opencode-writing-skills |
| Skill runtime (`venv-manager.sh`) | `~/.config/opencode/.scripts/` | openrafa/opencode-skill-runtime |
| Methodology docs | `~/src/openrafa/opencode-methodology` | openrafa/opencode-methodology |
| OMOS / oh-my-openagent (optional) | opencode plugin | code-yeongyu/oh-my-openagent |

`~/.agents/skills/` is the **shared skill directory**: opencode, pi, and omp all load the same skills from it.

## Process

### 1. Pre-flight

Confirm `git` and `bash` exist, and at least one agent runtime is present (opencode / pi / omp). Note which ones are available — the shared skills should be loadable by all of them afterwards.

### 2. Review the bootstrap script

Fetch and show the script to the user before running it (they own this machine; the script clones repos and writes into `~/.config/opencode/` and `~/.agents/`):

```bash
curl -fsSL https://raw.githubusercontent.com/openrafa/RAFA/main/get-started.sh
```

Explain what it does, then run it:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/openrafa/RAFA/main/get-started.sh)
```

Flags: `--dry-run` to preview, `--skip-omo` to skip the oh-my-openagent install, `--target DIR` to change where repos are cloned (default `~/src/openrafa`).

### 3. Verify each layer

After the script finishes, check — do not just trust the output:

- `~/.config/opencode/commands/` contains the command files (e.g. `code-review.md`, `get-started.md`).
- `~/.agents/skills/` contains `wiki*` (21 skills) and `humanizer*`.
- `~/.config/opencode/.scripts/venv-manager.sh` exists (if the skill runtime step ran).
- `opencode` still launches: `opencode --version`.
- If OMOS was installed, `tui.omo.json` / the opencode plugin entry is present.

### 4. Report

Summarize what landed, the two remaining manual steps, and the next commands:

1. **Providers/models** — `~/.config/opencode/opencode.json[c]` stays personal; add your providers there. The omo model-routing profiles are per-user too (see `opencode-methodology/docs/tool-layering.md`).
2. **Project rules** — create repo-root `AGENTS.md` (the only canonical rules filename); point the Agent at your vault path there if you use wiki skills.

Next steps to suggest:

- `/code-review` or `/feature-dev` to smoke-test commands.
- `wiki-query` / `wiki-lint` on a non-sensitive vault to smoke-test wiki skills.
- Read `~/src/openrafa/opencode-methodology/docs/tool-layering.md` for when to use opencode vs pi vs omp vs omo profiles.
