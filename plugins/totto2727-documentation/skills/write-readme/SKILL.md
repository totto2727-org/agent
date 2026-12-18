---
name: write-readme
description: Write or review README.md or an executable MoonBit README.mbt.md that takes a new user to a working first result.
---

# Write a README

Use [audit-english-docs](../audit-english-docs/SKILL.md) for the English writing baseline and review. This format applies to consumer entry points, not directory indexes.

## Rules

- The root and any independently acquired package use the full form. A nested package sharing the root setup uses the compact form. Its Usage may link to a concrete example, not a landing page.
- Usage shows the public operation and its result: a library call, CLI command and output, skill request and artifact, or GUI interaction and resulting state. A multi-package library may link directly to package-owned examples.
- Prerequisites and Setup cover the consumer's route, not contributor tools. For a library, show dependency declarations and imports. For an application, present supported temporary, persistent, and flake acquisition routes as alternatives, not steps. State when no prerequisites or setup are required.
- API must contain a public reference or lead directly to one. A registry landing page without an API index does not qualify. A CLI can provide exact help commands. Development links to AGENTS.md rather than duplicating it.

## Template

Use the [README template](assets/template.md.jinja) for both `README.md` and `README.mbt.md`. The full form is title and overview → `Usage` → `Key features` → `Prerequisites` → `Setup` → `API` → `Development` → `License`. Keep that order and License last when adding consumer sections. The compact form is title and overview → `Usage` → `API`. Keep the template footer on generated documents. When rendering Jinja, use `StrictUndefined` and `keep_trailing_newline=True`.

## Review

1. Identify the entry scope, then check the literal headings and their order against that form. Follow links delegated by Usage and API to the example and reference themselves.
2. Follow one supported route as a new user with only its stated prerequisites. Compare the result with the documented output. If a step cannot be run, say which one and why.
3. Where `README.md` links to `README.mbt.md`, edit the physical document once. Run executable README examples against the actual package and confirm the README cases ran, not just that the suite passed. Keep validation commands and symlink maintenance in AGENTS.md.
