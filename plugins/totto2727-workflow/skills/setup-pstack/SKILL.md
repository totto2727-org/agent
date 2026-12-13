---
name: setup-pstack
description: Set up pstack, check available execution routes through Orca, or configure models and reasoning budgets.
---

# Setup pstack

Use the current harness's settings instead of writing a second pstack settings file. For a readiness check, leave settings unchanged. For model or budget changes, use the chosen harness's own controls after confirmation.

## Steps

### 1. Detect available models

Follow the [worker selection guide](../poteto-mode/SKILL.md#workers) and the [Orca adapter](../poteto-mode/references/orca.md) for the selected host. List the models and effort levels that the selected Orca agent can request there. A registered agent ID is not a model ID or proof of authentication.

### 2. Load current state

Read saved role choices from the selected harness, including the candidate seats and judge. Use the harness default for roles without an explicit choice. Report what you could not verify. Do not replace the user's settings or migrate old model names by guesswork.

### 3. Budget, map, and confirm

When the user asks to choose models or change the budget, offer large, medium, and small budgets using the selected harness's supported effort levels. Keep existing choices unless the user changes them. Show implementation, verification, prose and judgment, and comparison or review roles separately. List every panel seat in order, distinguishing the candidates from the judge. Include inheriting the parent model if the route supports it. Ask the user to confirm the choices.

### 4. Validate

Ensure each chosen route supports the exact model and effort. Mark unavailable choices and ask the user to revise them. A cross-provider judge needs a model from another provider than the parent.

### 5. Apply the confirmed choices

Save confirmed role choices and panel seats with the selected harness's existing project or role settings when it supports them. Use the saved mapping on later runs. Do not create a pstack settings file, install software, or change account defaults. When the harness supports only per-launch options, return the role choices and panel seats as a reusable launch brief and say that the harness did not save them.

### 6. Confirm

Report the host, workspace, execution route, and choices, distinguishing a checked capability from a change actually applied. Verify the effective model and effort on the next requested run before claiming they took effect. Use [Poteto mode](../poteto-mode/SKILL.md) to start work once the route is clear.

### 7. Offer a verification skill (optional)

Check whether the project already has a way to drive the real app for proof. If not, offer [create-verification-skill](../create-verification-skill/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-verification/skills/create-verification-skill/SKILL.md)).

### 8. Offer a formal verification skill (optional)

Check whether the project already has a formal verification skill, such as one that runs a model checker or prover. If not, offer [create-formal-verification-skill](../create-formal-verification-skill/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-verification/skills/create-formal-verification-skill/SKILL.md)). Only generate an optional skill if the user accepts the offer.
