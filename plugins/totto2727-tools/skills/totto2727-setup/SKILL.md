---
name: totto2727-setup
description: Install or remove the totto2727 skill collection and its external skills with the Skills CLI.
---

# Manage the skill collection

Run `vpx skills` from the requested project root, or add `--global` for the user scope. Use `--agent universal` for the shared skills directory, or use the requested target. Check existing names with `vpx skills list` before changing them. Leave locally edited, shared, and host-provided skills alone.

- **Install:** Run `vpx skills add totto2727-org/agent --full-depth --skill '*' --agent universal --yes` for the collection. If an existing copy must be kept, select only the names to add instead of `'*'`. Add the external skills below by name with `vpx skills add <source> --full-depth --skill <name> --agent universal --yes` in the same scope and target.
- **Remove:** Run `vpx skills remove <names> --agent universal --yes` in the same scope and target for the names confirmed for removal. Do not use a wildcard.

| Skill                 | Source                                                                                  | Role                                                                                                                                                                                                           |
| --------------------- | --------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `visual-explainer`    | [nicobailon/visual-explainer](https://github.com/nicobailon/visual-explainer)           | Required renderer for [visual-explainer-ja](../visual-explainer-ja/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-documentation/skills/visual-explainer-ja/SKILL.md)). |
| `diagram-design`      | [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design)         | Complex figures in Japanese HTML reports.                                                                                                                                                                      |
| `typesafe-ai`         | [typesafe-ai/skills](https://github.com/typesafe-ai/skills)                             | Typed decision model design.                                                                                                                                                                                   |
| `modern-web-guidance` | [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance) | Browser guidance, including IME-safe submission.                                                                                                                                                               |
| `cli-e2e`             | [totto2727-org/e2e](https://github.com/totto2727-org/e2e)                               | CLI tests with Caseyard.                                                                                                                                                                                       |

For a minimal install, add only `visual-explainer` from this table. Orca and `oo` provide their own skills. Do not install or remove those through this workflow.
