---
name: principle-type-system-discipline
description: "Apply when designing types or reviewing signatures in a statically typed language. Model valid states, enforce conditions at construction, and parse external data at boundaries."
disable-model-invocation: true
---

# Type System Discipline

Make the compiler reject impossible states, mismatched primitives, and unhandled variants.

- **Enforce conditions at construction.** Give values with different meanings distinct types. If a type promises a condition, let callers obtain it only through a constructor or decoder that establishes that condition. Do not expose an unchecked construction path.
- **External data is untyped until parsed.** JSON, RPC payloads, CLI args, config, environment variables, and database rows go through a parse function at the boundary that returns the typed model.
- **Derive types from authoritative schemas.** When a schema file owns a shape, derive the type from it instead of hand-rolling a parallel one.

For a worked example of when to strengthen a type and when to stop, see [domain-type-modeling](../domain-type-modeling/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-knowledge/skills/domain-type-modeling/SKILL.md)).
