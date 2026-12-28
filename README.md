# Agent plugins

Choose a plugin for the task you are doing. Each [Agent Plugins 1.0.0](https://agent-plugins.org/) package distributes skills only. None declares an MCP server, agent, hook, or standalone command.

## Choose a plugin

- **Write or review documentation:** use `totto2727-documentation` (`write-readme`, `write-agents-md`, `write-adr`, `write-skill`, `technical-writing`, and `visual-explainer-ja`).
- **Apply language design rules or configure a task runner:** use `totto2727-knowledge` (`typescript-rules`, `rust-rules`, `moonbit-rules`, and `task-runner`).
- **Use connected services or research a source:** use `totto2727-external-information` (`cloudflare-ai`, `decision-model`, `doc-search`, `projektor`, and `web-search`).
- **Manage the skill collection:** use `totto2727-tools` (`totto2727-setup`).

## Install

### Start with one skill

Install [`totto2727-setup`](plugins/totto2727-tools/skills/totto2727-setup/SKILL.md) into the project from the repository root:

```bash
vpx skills add https://github.com/totto2727-org/agent --full-depth --skill totto2727-setup --agent universal --yes
```

Use `--global` for a user-wide installation instead. To bootstrap from another ref, use `https://github.com/totto2727-org/agent.git#REF` with its branch, tag, or commit. Then tell the agent what you want to do, for example: “Use `totto2727-setup` to set up Japanese HTML reports in this project.” The skill uses the map below to select the relevant `totto2727-*` plugins and installs only the selected skills and required external skills in the same scope. It can also remove named skills from that scope.

### Install one plugin instead

With a `c-plugin` version that supports `github:` sources, install one package by name:

```bash
c-plugin plugin add github:totto2727-org/agent/plugins/totto2727-documentation --all
```

Replace `totto2727-documentation` with another package listed below. Omit `--all` to select individual skills interactively. Use `--ref REF` for a branch, tag, or commit. Without it, installation resolves the default branch. The lock pins the resolved commit for synchronization.

## Plugin and skill map

For Japanese HTML reports, use [`visual-explainer-ja`](plugins/totto2727-documentation/skills/visual-explainer-ja/SKILL.md) with the [Visual Explainer renderer](https://github.com/nicobailon/visual-explainer). Use [Diagram Design](https://github.com/cathrynlavery/diagram-design) for complex figures. Orca supplies its own skills.

**Refers to** lists other skills in this repository linked or explicitly named in a skill or its reference material. These are reading paths, not automatic install dependencies. A cross-plugin link has a source fallback, so you can install a plugin alone.
The [`totto2727-setup` skill](plugins/totto2727-tools/skills/totto2727-setup/SKILL.md) uses the Skills CLI to select skills for a purpose and lists external sources with their installation conditions. The [Oxlint library](https://github.com/totto2727-org/oxlint) owns its diagnostic guide. Installing a skill does not install the npm package or enable a preset.
External tools are separate: Projektor, Context7, Cloudflare Browser Run, and Monid workflows route HTTPS or native CLI calls through `with-auth-proxy`, and hosted inference needs Cloudflare credentials. The mechanical documentation checks run locally. Only their optional semantic evaluation needs a configured inference service.

### [totto2727-documentation](plugins/totto2727-documentation/plugin.json)

Developer documentation, artifact templates, documentation quality checks, and skill reviews.

| Skill                                                                                      | Refers to                                                                                        |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| [technical-writing](plugins/totto2727-documentation/skills/technical-writing/SKILL.md)     | `cloudflare-ai`, `decision-model`, `write-adr`, `write-agents-md`, `write-readme`, `write-skill` |
| [visual-explainer-ja](plugins/totto2727-documentation/skills/visual-explainer-ja/SKILL.md) | None                                                                                             |
| [write-adr](plugins/totto2727-documentation/skills/write-adr/SKILL.md)                     | `technical-writing`                                                                              |
| [write-agents-md](plugins/totto2727-documentation/skills/write-agents-md/SKILL.md)         | `technical-writing`                                                                              |
| [write-readme](plugins/totto2727-documentation/skills/write-readme/SKILL.md)               | `technical-writing`                                                                              |
| [write-skill](plugins/totto2727-documentation/skills/write-skill/SKILL.md)                 | `technical-writing`                                                                              |

### [totto2727-external-information](plugins/totto2727-external-information/plugin.json)

Monid/TinyFish web research, Cloudflare AI inference and typed Decision Models, plus direct auth-proxy workflows for Projektor, Context7, and Cloudflare Browser Run.

| Skill                                                                                   | Refers to                                       |
| --------------------------------------------------------------------------------------- | ----------------------------------------------- |
| [cloudflare-ai](plugins/totto2727-external-information/skills/cloudflare-ai/SKILL.md)   | `decision-model`                                |
| [decision-model](plugins/totto2727-external-information/skills/decision-model/SKILL.md) | `cloudflare-ai`                                 |
| [doc-search](plugins/totto2727-external-information/skills/doc-search/SKILL.md)         | `web-search`                                    |
| [projektor](plugins/totto2727-external-information/skills/projektor/SKILL.md)           | None                                            |
| [web-search](plugins/totto2727-external-information/skills/web-search/SKILL.md)         | `cloudflare-ai`, `decision-model`, `doc-search` |

### [totto2727-knowledge](plugins/totto2727-knowledge/plugin.json)

Language-specific modeling and boundary rules plus task-runner and caching guides.

| Skill                                                                            | Refers to |
| -------------------------------------------------------------------------------- | --------- |
| [moonbit-rules](plugins/totto2727-knowledge/skills/moonbit-rules/SKILL.md)       | None      |
| [rust-rules](plugins/totto2727-knowledge/skills/rust-rules/SKILL.md)             | None      |
| [task-runner](plugins/totto2727-knowledge/skills/task-runner/SKILL.md)           | None      |
| [typescript-rules](plugins/totto2727-knowledge/skills/typescript-rules/SKILL.md) | None      |

### [totto2727-tools](plugins/totto2727-tools/plugin.json)

Install and remove the skill collection and its external dependencies.

| Skill                                                                      | Refers to                               |
| -------------------------------------------------------------------------- | --------------------------------------- |
| [totto2727-setup](plugins/totto2727-tools/skills/totto2727-setup/SKILL.md) | `decision-model`, `visual-explainer-ja` |

## Development and license

See [AGENTS.md](AGENTS.md) for repository checks, language rule generation (`gen-language-rule/`), and skill ownership. No repository-wide license is declared.
