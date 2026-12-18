---
name: write-agents-md
description: Write or review AGENTS.md instructions for an agent changing a repository or package.
---

# Write AGENTS.md

Use [audit-english-docs](../audit-english-docs/SKILL.md) for the English writing baseline and review. Include what changes how a maintainer or agent works in this checkout. Consumer setup and public API information belong in the README.

## Rules

- Put shared instructions at the root and only package-specific differences in nested guides. Where a `CLAUDE.md` alias is used, keep it as the relative symlink `CLAUDE.md -> AGENTS.md`.
- Document each command's working directory, environment and purpose. Distinguish behavior checks from formatting and static analysis. Do not invent tasks to populate a section.
- Pair each task-specific link with the condition for following it. Record current constraints, not the incident that prompted them.

## Template

Use the [AGENTS.md template](assets/template.md.jinja). After the title, keep populated sections in this order: `Repository structure`, `Development commands` (`Execution rules`, `Standard tasks`), `Architecture`, `Development tools`, `Package-specific rules`, `Task-specific documentation`, then `MoonBit README maintenance` for MoonBit projects. Omit empty sections. Keep the template footer on generated documents. For Jinja, use `StrictUndefined`, `keep_trailing_newline=True`, and a boolean `is_moonbit`.

## Review

1. Trace a representative change from its starting directory through its source, applicable instructions, and check. Verify commands and paths without running a deployment.
2. Check section order, root and nested ownership, alias targets, and conditional links. Remove instructions that duplicate consumer setup.
3. For MoonBit, verify the physical `README.mbt.md`, relative `README.md -> README.mbt.md` link, and README check and test commands against the actual package. Keep these maintenance details out of the consumer document.
