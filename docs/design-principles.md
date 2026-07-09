# Design Principles

> Language: [English](design-principles.md) · [中文](design-principles.zh-CN.md)


- Commands should describe workflow intent before tool mechanics.
- Commands should not assume one provider, model, GitHub organization, or private
  local path.
- Git and remote operations should be explicit user choices.
- Commands should preserve user changes and avoid destructive defaults.
- Installation should be copy-based and reversible.
