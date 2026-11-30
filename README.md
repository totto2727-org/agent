# Agent plugins

Choose a plugin for the task you are doing. Each [Agent Plugins 1.0.0](https://agent-plugins.org/) package distributes skills only. None declares an MCP server, agent, hook, or standalone command.

## Choose a plugin

- **Run a pstack workflow in Orca:** start with [`poteto-mode`](plugins/totto2727-workflow/skills/poteto-mode/SKILL.md) in `totto2727-workflow`. For example: “Compare two designs in separate Orca workers, using Codex for one and Jcode for the other.” The [Orca guide](plugins/totto2727-workflow/skills/poteto-mode/references/orca.md) distinguishes ordinary commands, handoffs, and supervised workers.
- **Choose a narrower workflow:** use `totto2727-engineering` for design and parallel reviews, `totto2727-verification` for executable checks or statecharts, and `totto2727-communication` for explanations and recaps.
- **Decide whether to reuse a library or prototype alternatives:** use [principle-exhaust-the-design-space](plugins/totto2727-principle/skills/principle-exhaust-the-design-space/SKILL.md).
- **Write or review a specific document:** use `write-readme` for README.md or README.mbt.md, `write-agents-md` for repository instructions, `write-adr` for architecture decisions, or `write-skill` for SKILL.md. Use `technical-writing` for general prose and `audit-english-docs` for English documentation audits.
- **Look up a design decision:** `totto2727-knowledge` covers domain type modeling, task graphs and caching, recurring job semantics, and where Git ignore patterns belong.
- **Use connected services or research a source:** use `totto2727-external-information`. Use `totto2727-tools` to manage the skill collection.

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
c-plugin plugin add github:totto2727-org/agent/plugins/totto2727-workflow --all
```

Replace `totto2727-workflow` with another package listed below. Omit `--all` to select individual skills interactively. Use `--ref REF` for a branch, tag, or commit. Without it, installation resolves the default branch. The lock pins the resolved commit for synchronization.

## Plugin and skill map

For Japanese HTML reports, use [`visual-explainer-ja`](plugins/totto2727-documentation/skills/visual-explainer-ja/SKILL.md) with the [Visual Explainer renderer](https://github.com/nicobailon/visual-explainer). Use [Diagram Design](https://github.com/cathrynlavery/diagram-design) for complex figures. Orca and the oo CLI supply their own skills.

**Refers to** lists other skills in this repository linked or explicitly named in a skill or its reference material. These are reading paths, not automatic install dependencies. A cross-plugin link has a source fallback, so you can install a plugin alone.
The [`totto2727-setup` skill](plugins/totto2727-tools/skills/totto2727-setup/SKILL.md) uses the Skills CLI to select skills for a purpose and lists external sources with their installation conditions. The [Oxlint library](https://github.com/totto2727-org/oxlint) owns its diagnostic guide. Installing a skill does not install the npm package or enable a preset.
External tools are separate: the OpenConnector workflows use the configured `oo` CLI, Monid workflows use the Monid CLI, and hosted inference needs Cloudflare credentials. The mechanical documentation checks run locally. Only their optional semantic evaluation needs a configured inference service.

### [totto2727-communication](plugins/totto2727-communication/plugin.json)

Code walkthroughs, design rationale, task framing, and progress reports.

| Skill                                                                                  | Refers to              |
| -------------------------------------------------------------------------------------- | ---------------------- |
| [bro](plugins/totto2727-communication/skills/bro/SKILL.md)                             | None                   |
| [how](plugins/totto2727-communication/skills/how/SKILL.md)                             | `poteto-mode`          |
| [in-your-own-words](plugins/totto2727-communication/skills/in-your-own-words/SKILL.md) | None                   |
| [ketchup](plugins/totto2727-communication/skills/ketchup/SKILL.md)                     | `bro`                  |
| [ketchup-video](plugins/totto2727-communication/skills/ketchup-video/SKILL.md)         | `ketchup`              |
| [reframe](plugins/totto2727-communication/skills/reframe/SKILL.md)                     | None                   |
| [sharpen](plugins/totto2727-communication/skills/sharpen/SKILL.md)                     | None                   |
| [teach](plugins/totto2727-communication/skills/teach/SKILL.md)                         | `how`, `unslop`, `why` |
| [why](plugins/totto2727-communication/skills/why/SKILL.md)                             | None                   |

### [totto2727-documentation](plugins/totto2727-documentation/plugin.json)

Developer documentation, artifact templates, documentation quality checks, and skill reviews.

| Skill                                                                                      | Refers to                                                                                     |
| ------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------- |
| [audit-english-docs](plugins/totto2727-documentation/skills/audit-english-docs/SKILL.md)   | `cloudflare-ai`, `decision-model`, `technical-writing`                                        |
| [technical-writing](plugins/totto2727-documentation/skills/technical-writing/SKILL.md)     | `audit-english-docs`, `unslop`, `write-adr`, `write-agents-md`, `write-readme`, `write-skill` |
| [unslop](plugins/totto2727-documentation/skills/unslop/SKILL.md)                           | None                                                                                          |
| [visual-explainer-ja](plugins/totto2727-documentation/skills/visual-explainer-ja/SKILL.md) | `ketchup`, `statechart`, `technical-writing`                                                  |
| [write-adr](plugins/totto2727-documentation/skills/write-adr/SKILL.md)                     | `technical-writing`                                                                           |
| [write-agents-md](plugins/totto2727-documentation/skills/write-agents-md/SKILL.md)         | `technical-writing`                                                                           |
| [write-readme](plugins/totto2727-documentation/skills/write-readme/SKILL.md)               | `technical-writing`                                                                           |
| [write-skill](plugins/totto2727-documentation/skills/write-skill/SKILL.md)                 | `technical-writing`                                                                           |

### [totto2727-engineering](plugins/totto2727-engineering/plugin.json)

Design alternatives, engineering reviews, parallel work, and evidence-based correction.

| Skill                                                                        | Refers to                                                                                                  |
| ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| [architect](plugins/totto2727-engineering/skills/architect/SKILL.md)         | `arena`                                                                                                    |
| [arena](plugins/totto2727-engineering/skills/arena/SKILL.md)                 | `poteto-mode`                                                                                              |
| [blast-radius](plugins/totto2727-engineering/skills/blast-radius/SKILL.md)   | `arena`, `how`, `unslop`, `why`                                                                            |
| [correct](plugins/totto2727-engineering/skills/correct/SKILL.md)             | None                                                                                                       |
| [figure-it-out](plugins/totto2727-engineering/skills/figure-it-out/SKILL.md) | `architect`, `arena`, `poteto-mode`, `show-me-your-work`                                                   |
| [interrogate](plugins/totto2727-engineering/skills/interrogate/SKILL.md)     | `arena`, `in-your-own-words`                                                                               |
| [no-comments](plugins/totto2727-engineering/skills/no-comments/SKILL.md)     | `architect`, `poteto-mode`, `principle-fix-root-causes`, `principle-redesign-from-first-principles`, `why` |
| [swarm](plugins/totto2727-engineering/skills/swarm/SKILL.md)                 | `poteto-mode`                                                                                              |

### [totto2727-external-information](plugins/totto2727-external-information/plugin.json)

Monid/TinyFish research, cost-aware Cloudflare AI inference and typed Decision Models, plus OpenConnector for Projektor, Context7, Browser Run, and GitHub.

| Skill                                                                                   | Refers to                                       |
| --------------------------------------------------------------------------------------- | ----------------------------------------------- |
| [cloudflare-ai](plugins/totto2727-external-information/skills/cloudflare-ai/SKILL.md)   | `decision-model`                                |
| [decision-model](plugins/totto2727-external-information/skills/decision-model/SKILL.md) | `cloudflare-ai`                                 |
| [doc-search](plugins/totto2727-external-information/skills/doc-search/SKILL.md)         | `web-search`                                    |
| [projektor](plugins/totto2727-external-information/skills/projektor/SKILL.md)           | None                                            |
| [web-search](plugins/totto2727-external-information/skills/web-search/SKILL.md)         | `cloudflare-ai`, `decision-model`, `doc-search` |

### [totto2727-knowledge](plugins/totto2727-knowledge/plugin.json)

Decision guides for domain types, task graphs, recurring jobs, and Git ignore scopes.

| Skill                                                                                    | Refers to                                                                 |
| ---------------------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| [domain-type-modeling](plugins/totto2727-knowledge/skills/domain-type-modeling/SKILL.md) | `principle-type-system-discipline`, `principle-use-standard-format-types` |
| [git-excludes](plugins/totto2727-knowledge/skills/git-excludes/SKILL.md)                 | None                                                                      |
| [scheduling](plugins/totto2727-knowledge/skills/scheduling/SKILL.md)                     | None                                                                      |
| [task-runner](plugins/totto2727-knowledge/skills/task-runner/SKILL.md)                   | `git-excludes`                                                            |

### [totto2727-principle](plugins/totto2727-principle/plugin.json)

Principles for design, implementation, and verification.

| Skill                                                                                                                                                | Refers to                             |
| ---------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------- |
| [principle-attack-the-premise](plugins/totto2727-principle/skills/principle-attack-the-premise/SKILL.md)                                             | None                                  |
| [principle-boundary-discipline](plugins/totto2727-principle/skills/principle-boundary-discipline/SKILL.md)                                           | None                                  |
| [principle-build-the-lever](plugins/totto2727-principle/skills/principle-build-the-lever/SKILL.md)                                                   | None                                  |
| [principle-encode-lessons-in-structure](plugins/totto2727-principle/skills/principle-encode-lessons-in-structure/SKILL.md)                           | None                                  |
| [principle-exhaust-the-design-space](plugins/totto2727-principle/skills/principle-exhaust-the-design-space/SKILL.md)                                 | None                                  |
| [principle-experience-first](plugins/totto2727-principle/skills/principle-experience-first/SKILL.md)                                                 | None                                  |
| [principle-explain-the-number](plugins/totto2727-principle/skills/principle-explain-the-number/SKILL.md)                                             | `benchmark-checklist`                 |
| [principle-fix-root-causes](plugins/totto2727-principle/skills/principle-fix-root-causes/SKILL.md)                                                   | None                                  |
| [principle-foundational-thinking](plugins/totto2727-principle/skills/principle-foundational-thinking/SKILL.md)                                       | `principle-sequence-verifiable-units` |
| [principle-guard-the-context-window](plugins/totto2727-principle/skills/principle-guard-the-context-window/SKILL.md)                                 | None                                  |
| [principle-laziness-protocol](plugins/totto2727-principle/skills/principle-laziness-protocol/SKILL.md)                                               | None                                  |
| [principle-make-operations-idempotent](plugins/totto2727-principle/skills/principle-make-operations-idempotent/SKILL.md)                             | None                                  |
| [principle-migrate-callers-then-delete-legacy-apis](plugins/totto2727-principle/skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md)   | None                                  |
| [principle-minimize-reader-load](plugins/totto2727-principle/skills/principle-minimize-reader-load/SKILL.md)                                         | None                                  |
| [principle-model-the-domain](plugins/totto2727-principle/skills/principle-model-the-domain/SKILL.md)                                                 | None                                  |
| [principle-never-block-on-the-human](plugins/totto2727-principle/skills/principle-never-block-on-the-human/SKILL.md)                                 | None                                  |
| [principle-outcome-oriented-execution](plugins/totto2727-principle/skills/principle-outcome-oriented-execution/SKILL.md)                             | None                                  |
| [principle-preserve-verification-integrity](plugins/totto2727-principle/skills/principle-preserve-verification-integrity/SKILL.md)                   | None                                  |
| [principle-prove-it-works](plugins/totto2727-principle/skills/principle-prove-it-works/SKILL.md)                                                     | None                                  |
| [principle-redesign-from-first-principles](plugins/totto2727-principle/skills/principle-redesign-from-first-principles/SKILL.md)                     | None                                  |
| [principle-separate-before-serializing-shared-state](plugins/totto2727-principle/skills/principle-separate-before-serializing-shared-state/SKILL.md) | None                                  |
| [principle-sequence-verifiable-units](plugins/totto2727-principle/skills/principle-sequence-verifiable-units/SKILL.md)                               | None                                  |
| [principle-subtract-before-you-add](plugins/totto2727-principle/skills/principle-subtract-before-you-add/SKILL.md)                                   | None                                  |
| [principle-test-behavior-not-implementation](plugins/totto2727-principle/skills/principle-test-behavior-not-implementation/SKILL.md)                 | None                                  |
| [principle-track-fork-divergence](plugins/totto2727-principle/skills/principle-track-fork-divergence/SKILL.md)                                       | None                                  |
| [principle-type-system-discipline](plugins/totto2727-principle/skills/principle-type-system-discipline/SKILL.md)                                     | `domain-type-modeling`                |
| [principle-use-standard-format-types](plugins/totto2727-principle/skills/principle-use-standard-format-types/SKILL.md)                               | None                                  |

### [totto2727-tools](plugins/totto2727-tools/plugin.json)

Install and remove the skill collection and its external dependencies.

| Skill                                                                      | Refers to                               |
| -------------------------------------------------------------------------- | --------------------------------------- |
| [totto2727-setup](plugins/totto2727-tools/skills/totto2727-setup/SKILL.md) | `decision-model`, `visual-explainer-ja` |

### [totto2727-verification](plugins/totto2727-verification/plugin.json)

Test-driven development, project verification skills, benchmarks, and executable TLA+ statecharts.

| Skill                                                                                                                   | Refers to                                          |
| ----------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------- |
| [benchmark-checklist](plugins/totto2727-verification/skills/benchmark-checklist/SKILL.md)                               | None                                               |
| [create-formal-verification-skill](plugins/totto2727-verification/skills/create-formal-verification-skill/SKILL.md)     | `maintain-formal-verification-skill`, `statechart` |
| [create-verification-skill](plugins/totto2727-verification/skills/create-verification-skill/SKILL.md)                   | `maintain-verification-skill`                      |
| [maintain-formal-verification-skill](plugins/totto2727-verification/skills/maintain-formal-verification-skill/SKILL.md) | `create-formal-verification-skill`                 |
| [maintain-verification-skill](plugins/totto2727-verification/skills/maintain-verification-skill/SKILL.md)               | `create-verification-skill`                        |
| [statechart](plugins/totto2727-verification/skills/statechart/SKILL.md)                                                 | None                                               |
| [tdd](plugins/totto2727-verification/skills/tdd/SKILL.md)                                                               | None                                               |

### [totto2727-workflow](plugins/totto2727-workflow/plugin.json)

pstack workflow selection, playbooks, and agent coordination on Orca.

| Skill                                                                                   | Refers to                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| --------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [automate-me](plugins/totto2727-workflow/skills/automate-me/SKILL.md)                   | `poteto-mode`, `unslop`, `write-skill`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| [manage-project-tasks](plugins/totto2727-workflow/skills/manage-project-tasks/SKILL.md) | `projektor`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| [poteto-help](plugins/totto2727-workflow/skills/poteto-help/SKILL.md)                   | `architect`, `arena`, `automate-me`, `benchmark-checklist`, `blast-radius`, `bro`, `correct`, `create-formal-verification-skill`, `create-verification-skill`, `domain-type-modeling`, `figure-it-out`, `how`, `in-your-own-words`, `interrogate`, `ketchup`, `ketchup-video`, `maintain-formal-verification-skill`, `maintain-verification-skill`, `no-comments`, `poteto-mode`, `recall`, `reflect`, `reframe`, `setup-pstack`, `sharpen`, `show-me-your-work`, `statechart`, `swarm`, `tdd`, `teach`, `technical-writing`, `unslop`, `why`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| [poteto-mode](plugins/totto2727-workflow/skills/poteto-mode/SKILL.md)                   | `architect`, `arena`, `benchmark-checklist`, `figure-it-out`, `interrogate`, `ketchup`, `no-comments`, `principle-attack-the-premise`, `principle-boundary-discipline`, `principle-build-the-lever`, `principle-encode-lessons-in-structure`, `principle-exhaust-the-design-space`, `principle-experience-first`, `principle-explain-the-number`, `principle-fix-root-causes`, `principle-foundational-thinking`, `principle-guard-the-context-window`, `principle-laziness-protocol`, `principle-make-operations-idempotent`, `principle-migrate-callers-then-delete-legacy-apis`, `principle-minimize-reader-load`, `principle-model-the-domain`, `principle-never-block-on-the-human`, `principle-outcome-oriented-execution`, `principle-prove-it-works`, `principle-redesign-from-first-principles`, `principle-separate-before-serializing-shared-state`, `principle-sequence-verifiable-units`, `principle-subtract-before-you-add`, `principle-test-behavior-not-implementation`, `principle-type-system-discipline`, `show-me-your-work`, `swarm`, `tdd`, `technical-writing`, `unslop`, `why`, `write-skill` |
| [recall](plugins/totto2727-workflow/skills/recall/SKILL.md)                             | `automate-me`, `poteto-mode`, `unslop`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| [reflect](plugins/totto2727-workflow/skills/reflect/SKILL.md)                           | `poteto-mode`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| [setup-pstack](plugins/totto2727-workflow/skills/setup-pstack/SKILL.md)                 | `create-formal-verification-skill`, `create-verification-skill`, `poteto-mode`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| [show-me-your-work](plugins/totto2727-workflow/skills/show-me-your-work/SKILL.md)       | `poteto-mode`, `principle-encode-lessons-in-structure`, `unslop`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |

## Development and license

See [AGENTS.md](AGENTS.md) for repository checks and skill ownership. See the [pstack comparison revisions and integration policy](docs/upstream-differences.md) before taking upstream changes. Each pstack skill includes its upstream MIT notice. No repository-wide license is declared.
