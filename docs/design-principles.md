# Design Principles

> Language: [English](design-principles.md) · [中文](design-principles.zh-CN.md)

- Commands describe workflow intent before tool mechanics.
- Commands do not assume one provider, model, GitHub organization, or private local path (provider-agnostic by design, not a "universal" drop-in for every team).
- Git and remote operations are explicit user choices.
- Commands preserve user changes and avoid destructive defaults.
- Installation is copy-based and reversible.
