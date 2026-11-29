---
name: principle-laziness-protocol
description: "Apply when refactoring, evaluating diff size, or tempted to add abstractions, layers, or signal threading. Bias toward deletion and the smallest change that solves the problem."
disable-model-invocation: true
---

# Laziness Protocol

Do not add configuration or abstractions for hypothetical needs.
Keep a wrapper only when it enforces an invariant, centralizes a reusable policy, or provides a typed boundary that the project needs today.

- **Consolidate decisions.** Do not repeat the same choice in several places. Put it behind one source of truth and pass the result as a simple flag.
- **Minimize the diff.** Make the smallest change that solves the problem. Fewer lines beat "elegant" boilerplate.

## Example: choosing a test database

If an ORM already lets tests select a different database at setup, a wrapper that merely forwards its calls adds no useful boundary.
