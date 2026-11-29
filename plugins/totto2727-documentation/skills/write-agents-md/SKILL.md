---
name: write-agents-md
description: Write or review AGENTS.md instructions for an agent changing a repository or package.
---

# Write AGENTS.md

Use [technical-writing](../technical-writing/SKILL.md) as the baseline for writing and review. The rules below specialize it for instructions that apply inside a checkout.

## Rules

Record what changes how an agent works **in this checkout**: the environment, where a command runs, which file owns generated output, or an action that requires approval. Keep shared instructions at the root and only package-specific differences in nested guides. Link a specialized procedure from the task that needs it rather than requiring it on every edit.

## Template

```markdown
# <Repository or package>

## Working environment

<Working directory and required environment for the commands below.>

## Change and verify

| When changing | Edit here          | Verify with | What the check proves                    |
| ------------- | ------------------ | ----------- | ---------------------------------------- |
| <Artifact>    | <Canonical source> | <Command>   | <Observable behavior or static property> |

## Boundaries

<Non-obvious ownership, approval limits, or a conditional link to a package guide.>
```

## Review

1. Pick a representative change. Trace its source, applicable instructions, and check from the directory where an agent would start.
2. Verify paths and commands against the checkout. Distinguish behavioral tests from formatting or lint checks. Do not run a deployment to verify its spelling.
3. Compare root and nested guidance. Remove duplicate policy and resolve conflicting instructions for the same path.
