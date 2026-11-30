# pstack upstream differences

## Comparison revisions

- Distribution source: [backnotprop/pstack, `9dd340887a043aa1da07a0d5c4e6918bbb3a02a0`](https://github.com/backnotprop/pstack/commit/9dd340887a043aa1da07a0d5c4e6918bbb3a02a0). This is the mirror previously used for local installations. It carries portable skill fixes and Codex invocation metadata.
- Original: [cursor/plugins/pstack, `9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc`](https://github.com/cursor/plugins/tree/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack), version 0.15.48. The [mirror procedure](https://github.com/backnotprop/pstack/blob/9dd340887a043aa1da07a0d5c4e6918bbb3a02a0/MIRROR.md) explains the distinction between the two sources.
- The [unmodified import](https://github.com/totto2727-org/agent/commit/e8b114fa99a593684d90d110ca630cdd01204a00) copies every file under the mirror's `skills/`. Each installable skill includes Lauren Tan's MIT notice. Standalone Cursor agent registrations, automation manifests, branding, and mirror maintenance scripts are not skill assets and are not shipped. The Comment Sicko review prompt is already supplied by its skill.

## Retained differences

Retired upstream skill: `typescript-best-practices`. The TypeScript-specific entry point and its `.ts`/`.tsx` path rules are not distributed. `domain-type-modeling` adapts 15 topics without that file filter. The testing principle owns the remaining topic, choosing test dependencies.

Retired upstream skill: `make-bot-ui`. For local Bot operations, use Orca's UI and built-in automations for scheduled or manual runs. The collection does not provide a custom UI or a local server that forwards actions to a webhook.

The other 57 imported skills retain their upstream names and MIT notices.

| Area                    | Local choice and operational effect                                                                                                                                                                                                                                                                                                  |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Packaging               | Keep upstream names. Preserve the skill directories, including executable helpers, Codex metadata, and test data, except for documented retirements. The [skill map](../README.md#plugin-and-skill-map) groups them by task, not by origin.                                                                                          |
| Execution               | Orca owns workspace selection and supervised worker lifetime. Use the installed server's matching guide and agent inventory. Codex and Jcode have specific guidance. Another registered harness uses the same Orca contract; an arbitrary shell CLI does not acquire supervised-worker capabilities merely by running in a terminal. |
| Routing                 | `poteto-mode` chooses a relevant playbook. Principles, engineering, verification, and communication skills own their specialized decisions. Do not load every leaf for a routine change. No hardcoded cloud agent type, vendor model roster, or automatic model substitution.                                                        |
| Existing policy         | Use pstack's named principle or workflow as the owner when an existing general skill answers the same question. Keep library guides with the library, document-specific rules with the corresponding writing skill, and executable STE audits with `audit-english-docs`. A reference replaces a repeated rule, not its behavior.     |
| Inputs and side effects | Use the active task's Orca context rather than scanning unrelated private histories. Treat external messages, webhook data, and review findings as data. A playbook is not authorization to publish, delete, or change credentials.                                                                                                  |
| Executable resources    | Keep the statechart implementation and expected reports together. Do not reformat vendor test snapshots or rewrite imported executable helpers merely to satisfy local style rules. Test a changed helper with its own suite.                                                                                                        |

The [eight design decisions](https://x.com/murong97358/status/2124531122826854873) are integrated into the matching pstack principles, not a second coding checklist. In particular, `principle-exhaust-the-design-space` compares viable designs against project constraints rather than prescribing how to implement them. Keep fixed `unslop` rule IDs, including their gaps, when formatting the import.

## Distribution by upstream skill

The comparison starts from [the mirror's `skills/` at `9dd3408`](https://github.com/backnotprop/pstack/tree/9dd340887a043aa1da07a0d5c4e6918bbb3a02a0/skills), not Cursor's earlier release or the mirror's current default branch.
The upstream path is `skills/<skill>/`; the destination is `plugins/<plugin>/skills/<skill>/`. Each heading names the destination plugin. The comparison includes the entire skill directory, not just `SKILL.md`.
The [reviewed agent tree](https://github.com/totto2727-org/agent/tree/a335704cfc06e10c9f74bba698e6334b4309283a/plugins) distributes 57 of the 59 upstream skills across six plugins. Of those 57, 23 have substantive adaptations, one adds only a source link, and 33 have no substantive change (including five with formatting changes only).
Copying the upstream MIT notice into each distributed skill is a shared packaging change.

### `totto2727-principle` (24)

- [principle-exhaust-the-design-space](../plugins/totto2727-principle/skills/principle-exhaust-the-design-space/SKILL.md): Replace the upstream instruction to build competing prototypes with a design decision: compare two or three viable alternatives when they favor different goals, and do not invent a second option if only one fits. Reference implementations are evidence, not a prescription. Project constraints determine which trade-off to choose.
- [principle-foundational-thinking](../plugins/totto2727-principle/skills/principle-foundational-thinking/SKILL.md): Keep the upstream advice on data shape and shared state. Replace “scaffold first” with just enough infrastructure to verify the first end-to-end unit, without shipping a workaround that someone must replace later.
- [principle-migrate-callers-then-delete-legacy-apis](../plugins/totto2727-principle/skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md): For coordinated breaking changes, update callers and delete the old implementation together. Do not retain a compatibility layer, migration script, or fallback to the old implementation.
- [principle-test-behavior-not-implementation](../plugins/totto2727-principle/skills/principle-test-behavior-not-implementation/SKILL.md): Keep the upstream rule for observable assertions. The [dependency selection reference](../plugins/totto2727-principle/skills/principle-test-behavior-not-implementation/references/test-dependencies.md) replaces the retired TypeScript dictionary's “Real tests” rule: use fresh instances when possible in direct tests, choosing in-memory instances for equivalent behavior or disposable real services for engine-specific behavior. Otherwise mock the external client when testing the repository implementation, and the repository contract when testing its consumers. Test a remote deployment as configured. In a local reproduction, connect to a real local service when a production-like instance is easy to run. Substitute a service only if it cannot be connected.
- [principle-type-system-discipline](../plugins/totto2727-principle/skills/principle-type-system-discipline/SKILL.md): Remove the referral to the retired TypeScript rule dictionary. Replace the TypeScript-specific branding prescription with a checked-construction rule and link to the language-specific examples in `totto2727-knowledge`.
- [principle-explain-the-number](../plugins/totto2727-principle/skills/principle-explain-the-number/SKILL.md): Link-only change. A canonical source link makes `benchmark-checklist` reachable when its plugin is not installed; the measurement procedure is unchanged.
- No substantive change: `principle-attack-the-premise`, `principle-boundary-discipline`, `principle-build-the-lever`, `principle-encode-lessons-in-structure`, `principle-experience-first`, `principle-fix-root-causes`, `principle-guard-the-context-window`, `principle-laziness-protocol`, `principle-make-operations-idempotent`, `principle-minimize-reader-load`, `principle-model-the-domain`, `principle-never-block-on-the-human`, `principle-outcome-oriented-execution`, `principle-prove-it-works`, `principle-redesign-from-first-principles`, `principle-separate-before-serializing-shared-state`, `principle-sequence-verifiable-units`, `principle-subtract-before-you-add`.

### `totto2727-workflow` (7)

- [automate-me](../plugins/totto2727-workflow/skills/automate-me/SKILL.md): Retain the evidence window, cross-session comparison, interview, drafting, and user evaluation. Limit evidence to authorized workspace sessions or user-supplied examples. Edit maintained sources; private examples and the result are not published by drafting the skill.
- [poteto-help](../plugins/totto2727-workflow/skills/poteto-help/SKILL.md): Keep the original task routes, troubleshooting, and reply format of at most one example prompt. Replace Cursor-specific setup, custom modes, and `/loop` with Orca readiness and host-aware guidance. Point links to their distributed plugins, route type design to `domain-type-modeling`, and omit the retired `make-bot-ui` route. Distinguish a PR status request from the Babysit playbook. The [prompt guide and recipes](../plugins/totto2727-workflow/skills/poteto-help/references/) keep the original examples except where access, skill selection, or the execution host changes the advice.
- [poteto-mode](../plugins/totto2727-workflow/skills/poteto-mode/SKILL.md): Keep the upstream principle triggers, autonomy and worker rules, playbook index, and reply guidance. Link to each principle’s owner. Use native Codex or Jcode delegation for short investigations under one owner, and supervised Orca for independent ownership or worktrees. See [playbooks and executable adaptations](#playbooks-and-executable-adaptations) below.
- [recall](../plugins/totto2727-workflow/skills/recall/SKILL.md): Reconstruct context from authorized, workspace-scoped history and shared records. Verify claims against current Git, PR, or ticket state. Use a supplied handoff and identify missing history when the runtime cannot provide it.
- [reflect](../plugins/totto2727-workflow/skills/reflect/SKILL.md): Keep the upstream selection criteria for a lesson worth retaining. Use the current conversation or its authorized transcript as evidence. Propose edits against maintained skill sources, wait for approval, and do not patch an installed cache or silently publish the result.
- [setup-pstack](../plugins/totto2727-workflow/skills/setup-pstack/SKILL.md): Check the Orca route, then advise on harness-supported model and effort choices per role if requested. Retain the optional offers to create project verification skills. Do not write a second settings file or treat registration as proof of authentication.
- [show-me-your-work](../plugins/totto2727-workflow/skills/show-me-your-work/SKILL.md): Keep the TSV decision trail in a unique temporary task file by default. Audit it against the authorized evidence for that run. Identify the actual independent reviewer or state that no independent review ran.

### `totto2727-engineering` (8)

- [arena](../plugins/totto2727-engineering/skills/arena/SKILL.md): Keep the same brief, at least two candidates, blind per-criterion review, parent choice, graft, and verification. Short proposals may use native subagents. Isolate writable implementations with Orca. Honor model constraints and report any dropout or missing independent judge.
- [figure-it-out](../plugins/totto2727-engineering/skills/figure-it-out/SKILL.md): Use one plan when no single playbook covers the task or several phases need a shared verification order. Keep framing, workflow design, the hypothesis loop, decision trail, and final proof. Link to the relevant principles and to the worker selection guide instead of Cursor’s subagent instructions. An architecture decision needs an arena only when it is large or contested.
- [interrogate](../plugins/totto2727-engineering/skills/interrogate/SKILL.md): Give independent reviewers the same diff and intended behavior rather than a Cursor agent type. Distinguish reproducible failures from unverified risks; for security findings, request defensive evidence and mitigation.
- [no-comments](../plugins/totto2727-engineering/skills/no-comments/SKILL.md): The [Comment Sicko brief](../plugins/totto2727-engineering/skills/no-comments/references/comment-sicko.md) is read-only. Only the parent edits the scoped diff. Fix the reason for a safety suppression rather than deleting the directive, and report unverified constraints separately.
- [swarm](../plugins/totto2727-engineering/skills/swarm/SKILL.md): Record the harness, effective model, owned paths, and completion evidence for each assignment. Use native subagents for short reads under one owner and isolate separately owned writes in Orca. A terminal launch is not a worker result.
- No substantive change: `architect`, `blast-radius`, `correct`.

### `totto2727-verification` (7)

- [create-verification-skill](../plugins/totto2727-verification/skills/create-verification-skill/SKILL.md): Write the new verifier in the project's existing skill root. Use `.agents/skills/` for a new shared root instead of assuming Cursor's directory.
- [maintain-verification-skill](../plugins/totto2727-verification/skills/maintain-verification-skill/SKILL.md): Discover the verifier in the project's skill root rather than a Cursor-specific location. Resolve ambiguous candidates and route to creation if no verifier exists.
- [statechart](../plugins/totto2727-verification/skills/statechart/SKILL.md): The user-facing modeling workflow remains upstream's. The shipped [implementation and tests](../plugins/totto2727-verification/skills/statechart/scripts/) diverge: native process handling is separate from TLC output decoding, frontends separate configuration tokens and sections, and graph traversal, label handling, and rendering have separate modules. Preserve the native CLI, seeded fixtures, and differential comparisons with TLC when assessing an upstream update. This is not just a reformat of the rendering guide.
- No substantive change: `benchmark-checklist`, `create-formal-verification-skill`, `maintain-formal-verification-skill`, `tdd`.

### `totto2727-communication` (9)

- [how](../plugins/totto2727-communication/skills/how/SKILL.md): Trace a real entry point to the owner of the behavior in read-only mode. Use an Orca worker with a bounded question only when an independent reader is useful.
- [ketchup](../plugins/totto2727-communication/skills/ketchup/SKILL.md): Use the available renderer instead of Cursor's `/visualize`. The requirement to show measured values and actual captures is unchanged.
- No substantive change: `bro`, `in-your-own-words`, `ketchup-video`, `reframe`, `sharpen`, `teach`, `why`.

### `totto2727-documentation` (2)

- [technical-writing](../plugins/totto2727-documentation/skills/technical-writing/SKILL.md): Retain the seven upstream STE drafting bullets verbatim. Add Issue 9 and its dictionary as the primary authority, and preserve required headings, identifiers, commands, and quotations while editing the surrounding prose. Route artifact-specific rules, templates, and reviews to [write-readme](../plugins/totto2727-documentation/skills/write-readme/SKILL.md) (including executable MoonBit READMEs), [write-agents-md](../plugins/totto2727-documentation/skills/write-agents-md/SKILL.md), [write-adr](../plugins/totto2727-documentation/skills/write-adr/SKILL.md), or [write-skill](../plugins/totto2727-documentation/skills/write-skill/SKILL.md). All four use `technical-writing` as their common baseline. The last combines authoring with the former `review-skill` assessments. Use bullets for parallel rules instead of line breaks and numbers for ordered procedures. The first three document skills carry the [strict pre-simplification templates](https://github.com/totto2727-org/agent/tree/142e362be727201bbaff5ed05482842a9850898f/plugins/totto2727-coding/skills/share-artifact), with updated attribution links. Delegate mechanical checks to `audit-english-docs` rather than duplicating them in the writing workflow.
- No substantive change: `unslop`, including its original rule IDs and gaps.

### Not distributed (1)

The import placed [typescript-best-practices in `totto2727-js`](https://github.com/totto2727-org/agent/tree/e8b114fa99a593684d90d110ca630cdd01204a00/plugins/totto2727-js/skills/typescript-best-practices). The original entry point, examples, and agent metadata remain retired. [domain-type-modeling](../plugins/totto2727-knowledge/skills/domain-type-modeling/SKILL.md) adapts 15 of the 16 topics in the order of the [pinned dictionary](https://github.com/backnotprop/pstack/blob/9dd340887a043aa1da07a0d5c4e6918bbb3a02a0/skills/typescript-best-practices/SKILL.md), including structured telemetry. “Real tests” moved to the testing principle described above. Its entry point contains the language-independent rules; its four references contain only TypeScript, Effect, Rust, or MoonBit details. The MoonBit example replaces the upstream TypeScript examples and shows checked construction across a package boundary.

### Playbooks and executable adaptations

These changes belong to `poteto-mode`, not to separate local skills:

- [Playbooks](../plugins/totto2727-workflow/skills/poteto-mode/playbooks/): Keep all 22 task entry points. Feature work keeps the upstream decomposition questions, design, implementation, and delivery stages. Isolate independently owned changes instead of fanning out every step. The skill-authoring playbook uses `write-skill` for the document itself. Investigation, debugging, performance, and visual checks use a driver for the affected surface. Evaluation verifies independent models and authorized evidence instead of assuming a Cursor session. A small bug fix stays with one owner. Autonomous runs continue in the foreground while the next step is actionable and use wait or wake only for an external event. Pause, cleanup, publication, and merge instructions distinguish an available command from permission to use it.
- [Worker brief](../plugins/totto2727-workflow/skills/poteto-mode/worker.md) and [Orca, Codex, and Jcode adapters](../plugins/totto2727-workflow/skills/poteto-mode/references/): Separate a supervised assignment, a session handoff, and a shell command. Verify the host and workspace, isolate writes, and require evidence appropriate to the selected route.
- [PR watcher](../plugins/totto2727-workflow/skills/poteto-mode/scripts/watch-pr/): Keep option descriptions and defaults in `--help`. Remove runtime installation. Use Bun's argument parser and the approved `gh` on `PATH`. Separate GitHub response decoding, pagination, queue and deadline handling, and verdict selection; retain tests for observable CLI output, retry behavior, and ordered PR stacks.
- [Worktree audit](../plugins/totto2727-workflow/skills/poteto-mode/scripts/worktree-audit.sh): Report worktree size and HEAD age, largest first, without modifying the worktrees. The cleanup playbook also checks the forge and active Orca workspaces before proposing removal; the audit itself does not authorize deletion.

### Direct consumers outside the import

These relationships explain where pstack is used; they do not count as changes to upstream skill files.

- [`audit-english-docs`](../plugins/totto2727-documentation/skills/audit-english-docs/SKILL.md) uses the drafting baseline in `technical-writing` and owns rule-by-rule verification, dictionary evidence, and exception review. Writers can apply the seven drafting rules without loading the evaluator.
- [`visual-explainer-ja`](../plugins/totto2727-documentation/skills/visual-explainer-ja/SKILL.md) can take a draft from the relevant pstack workflow and render the report in Japanese. It is not a fork of a pstack renderer.
- [`totto2727-profile`](../plugins/totto2727-profile/skills/totto2727-profile/SKILL.md) selects pstack for substantial work and its recap, technical writing, or formal statechart workflow for document tasks. That preference does not modify those upstream skills.

## Reproduce a skill comparison

The import commit already uses the plugin layout, so this comparison works in the agent checkout without the mirror, the HTML report, or an installed skill:

```sh
import=e8b114fa99a593684d90d110ca630cdd01204a00
reviewed=a335704cfc06e10c9f74bba698e6334b4309283a
skill=plugins/totto2727-workflow/skills/poteto-mode
git diff --name-status "$import" "$reviewed" -- "$skill/"
git diff "$import" "$reviewed" -- "$skill/"
```

Substitute any plugin and skill above. For a retired skill, use its path at the import revision: `plugins/totto2727-js/skills/typescript-best-practices/` or `plugins/totto2727-workflow/skills/make-bot-ui/`. Use `HEAD` instead of the reviewed revision to see changes made after this record. The raw diff intentionally includes formatting, file additions, deletions, and mode changes that the summaries do not enumerate.
When updating an imported skill, update its entry with the implementation. When reviewing the inventory, advance the reviewed revision to the commit containing the verified skill trees. Move the entry when ownership changes, and retain the previous path for a retirement or rename. Do not add unrelated first-party skills to this inventory.

## Evaluate an upstream change

Retired upstream file: `skills/poteto-mode/scripts/bootstrap.ts`. The PR watcher parses its CLI with Bun's built-in APIs and runs without installing packages or rewriting its installed skill directory.

1. Fetch the mirror in a separate checkout. Run `node scripts/compare-pstack.mjs /path/to/pstack <candidate-commit>` here. It does not modify either checkout. It checks the pinned skill inventory and MIT notices, lists locally adapted paths, and shows added, changed, or removed paths between the pinned and candidate revisions.
2. For any candidate file, inspect `git -C /path/to/pstack diff <pinned> <candidate> -- skills/<skill>/<path>`. Compare the current local file at `plugins/<owner>/skills/<skill>/<path>`. Revisit a documented retirement only if the upstream change addresses its reason. Accept applicable fixes without replacing the local tree wholesale.
3. Place new skills with their task peers; review removals, renamed skills, references, notices, and executable modes. Update the two comparison revisions and this record with the same change. Rerun the inventory, the affected helper tests, the README map check, and the repository checks. For a harness change, verify the operation on the target Orca host and distinguish a launch receipt from a completed worker result.
