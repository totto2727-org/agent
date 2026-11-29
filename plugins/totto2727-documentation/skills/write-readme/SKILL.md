---
name: write-readme
description: Write or review README.md or an executable MoonBit README.mbt.md that takes a new user to a working first result.
---

# Write a README

Use [technical-writing](../technical-writing/SKILL.md) as the baseline for writing and review. The rules below specialize it for a project's public entry point.

## Rules

Write for someone deciding whether and how to use the project, not someone maintaining its internals. Show one supported route from installation to an observable result. Put each prerequisite before the step that needs it. Present alternative installation methods as choices, not successive steps. Follow the project's template. If `README.md` points to or is generated from an executable `README.mbt.md`, edit the canonical MoonBit document instead of maintaining the example twice. Use the spelling and case in the checkout.

## Template

```markdown
# <Project>

<Who uses it, for what task, and what they get.>

## Get started

1. <Install the prerequisites for this route.>
2. <Run a public command or call the library API.>
3. <Show the expected output or state change.>

## Next steps

<Link to the next user task, public reference, and license. Link contributor setup separately.>
```

## Review

1. Follow the default route as a new user with only the stated prerequisites. Compare the result with the example. For `README.mbt.md`, run its executable examples with the package's configured MoonBit test command (normally `moon test`) and confirm that the README cases actually ran. If a step cannot be run, say which one and why.
2. Check that names, commands, and public APIs exist in the documented version and that links reach their named destinations.
3. Move maintainer-only instructions out of the first-use path. A reader should not have to configure a development checkout to use a published package unless that is a real prerequisite.
