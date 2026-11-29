---
name: setup-pstack
description: Check whether the current workspace and harness are ready to run pstack through Orca. Use for pstack setup or questions about available execution routes.
---

# Check pstack setup

Follow the discovery steps in the [Orca adapter](../poteto-mode/references/orca.md). Report the selected execution host, target workspace, registered agent IDs, and which route fits the requested task. A registered agent is not evidence of authentication or successful execution.

## Model and effort choices

For a readiness check, keep the current harness settings. If the user asks which models to use or wants to change their reasoning budget:

1. Check the models and effort levels the selected harness can actually request in this workspace. Do not treat an Orca agent ID as a model ID. If the requested route is missing, name the prerequisite instead of substituting another model.
2. Start with the current choices. Ask which roles should change and what reasoning budget the user wants. For a panel, show each runner or reviewer separately. For a cross-model judgment, identify the judge as well as the runners.
3. Show the affected roles, model IDs, and supported effort levels. Mark unavailable choices and ask the user to confirm or revise the plan. Check the effective model and effort on the next requested run before reporting them as applied.

Report what was checked and what, if anything, changed. Do not create a pstack settings file, install software, or change account defaults as part of this check. Use [Poteto mode](../poteto-mode/SKILL.md) to start work once the route is clear.

## Optional project verification

Check whether the project already has a way to drive the real app for proof. If not, offer [create-verification-skill](../create-verification-skill/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-verification/skills/create-verification-skill/SKILL.md)).

If the user wants to prove a property beyond the cases tests cover, check whether the project already has a model checker, proof, or equivalent verifier. If it needs a project-local skill for that work, offer [create-formal-verification-skill](../create-formal-verification-skill/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-verification/skills/create-formal-verification-skill/SKILL.md)). Only generate a skill if the user accepts the offer.
