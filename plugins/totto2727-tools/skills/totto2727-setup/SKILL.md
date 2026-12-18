---
name: totto2727-setup
description: Set up the totto2727 agent collection for a task by selecting its plugins' skills and the external skills they need. Use the Skills CLI to install or remove them.
---

# Set up the totto2727 agent collection

1. Use the [plugin and skill map](https://github.com/totto2727-org/agent#plugin-and-skill-map) to match the user's purpose to one or more `totto2727-*` plugins. Start with the relevant entry skills. For a whole plugin, select all the names in its section. Add skills from other plugins only when the chosen workflow uses them. **Refers to** lists references, not mandatory dependencies.
2. Use the requested project root and agent target. Add `--global` for user scope, and use `--agent universal` for the shared skills directory. Check existing names with `vpx skills list` in that scope and target. Install from `totto2727-org/agent` with `--full-depth` and pass the selected skill names, not plugin names or a wildcard, to `--skill`. Leave existing skills in place.
3. Add the external skills from the table only when their condition applies. Run `vpx skills add <source> --full-depth --skill <name> --agent universal --yes` in the same scope, substituting the chosen agent target if different. For other library workflows, check the selected skill for an official source and use its exact skill name. Do not install or remove host-provided Orca or `oo` skills.
4. List the installed skills again and report the selected plugins, installed names, and any missing prerequisites. To uninstall named skills from that scope, use `vpx skills remove <names> --yes` (add `--global` for user scope). Leave locally edited copies and skills used by other agents or workflows in place. Check the list again after removal.

For example, set up a Japanese technical HTML report by selecting `totto2727-documentation` and its required renderer:

```bash
vpx skills add totto2727-org/agent --full-depth --skill visual-explainer-ja audit-english-docs --agent universal --yes
vpx skills add nicobailon/visual-explainer --full-depth --skill visual-explainer --agent universal --yes
```

| External skill        | Source                                                                                  | Add when                                                                                                                                                                                                                                   |
| --------------------- | --------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `visual-explainer`    | [nicobailon/visual-explainer](https://github.com/nicobailon/visual-explainer)           | Required when selecting [visual-explainer-ja](../visual-explainer-ja/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-documentation/skills/visual-explainer-ja/SKILL.md)).                           |
| `diagram-design`      | [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design)         | The report needs a figure that the renderer's standard components cannot express clearly.                                                                                                                                                  |
| `typesafe-ai`         | [typesafe-ai/skills](https://github.com/typesafe-ai/skills)                             | The task includes designing typed decision questions with [decision-model](../decision-model/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-external-information/skills/decision-model/SKILL.md)). |
| `modern-web-guidance` | [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance) | The task needs browser or frontend guidance, such as IME-safe form submission.                                                                                                                                                             |
| `cli-e2e`             | [totto2727-org/e2e](https://github.com/totto2727-org/e2e)                               | The task needs CLI end-to-end tests with Caseyard.                                                                                                                                                                                         |
