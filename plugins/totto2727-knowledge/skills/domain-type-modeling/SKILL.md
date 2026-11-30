---
name: domain-type-modeling
description: Design and review typed models, constructors, input decoders, and their call sites across TypeScript, Effect, Rust, and MoonBit.
---

# Domain type modeling

These rules apply across languages. See [type-system discipline](../principle-type-system-discipline/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-principle/skills/principle-type-system-discipline/SKILL.md)) for the underlying principle.
For URLs, paths, and dates, use [standard format types](../principle-use-standard-format-types/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-principle/skills/principle-use-standard-format-types/SKILL.md)) rather than modeling the format again.

Language notes: [TypeScript](references/typescript.md) · [TypeScript with Effect](references/effect.md) · [Rust](references/rust.md) · [MoonBit](references/moonbit.md).

| Rule                                    | What to check                                                                                                                                                                                                   |
| --------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Discriminated unions                    | Give each state its own payload. A success value and a failure reason should not coexist merely because both fields are optional.                                                                               |
| Validated construction                  | Distinguish values with different meanings. If a type promises a condition, expose only constructors or decoders that establish it. Do not manufacture a value by assertion or by filling in its fields.        |
| Constructive modeling                   | Prefer a shape in which the bad value cannot exist: a first item plus a tail for a nonempty sequence, pairs for paired items, a start plus a nonnegative duration for a range.                                  |
| Simplest total type                     | Strengthen the input only when an operation needs that guarantee. If absence is legitimate, return an optional result instead of asserting that the item exists.                                                |
| Unknown over unchecked input            | Treat external values as untrusted until decoded. A generic JSON value, for example, is not yet a review.                                                                                                       |
| Schemas before hand-written guards      | Reuse the project's runtime schema or decoder. Do not add a schema library for one guard or keep a second hand-written copy of the schema.                                                                      |
| No unchecked casts                      | A cast is not validation. Fix the missing discriminant, overly broad input, or unchecked boundary instead.                                                                                                      |
| Narrowing                               | Prefer matching a declared variant. Otherwise check the property, runtime type, or value on which the decision actually depends before resorting to a custom predicate.                                         |
| Truthful type guards                    | A guard must prove its full claim. The existence of an `id` field proves neither its type nor its validity.                                                                                                     |
| Exhaustiveness                          | A new variant should expose every decision that needs updating. Match closed variants explicitly; avoid a catch-all that silently assigns new cases an existing meaning.                                        |
| Checked literals rather than assertions | Check authored constants against their required shape without discarding useful precision. A compile-time check does not validate external input.                                                               |
| Boundary validation                     | Decode RPC, config, and persisted data where they enter. Handle rejected input there and pass the validated value inward. Choose unknown-field and persisted-version behavior according to the actual contract. |
| Schema-derived types                    | When a protocol, schema, or generated model owns a shape, derive or project from it. Do not maintain an independent interface for the same fields.                                                              |
| Named arguments                         | Make swappable arguments distinguishable at the call site: labeled arguments, a record, or distinct types. Keep positional calls when already clear or a measured hot path warrants them.                       |
| Structured telemetry                    | Emit a named event with enough structured context to find a failure by ID or operation. Use the application logger, not ad hoc console output.                                                                  |

## Example: a review that requests changes

A draft may have no reasons, so an ordinary list is enough. A submitted request for changes must have at least one nonblank reason. These are two different guarantees: a first item plus a tail rules out an empty list; a checked constructor for each reason rules out blank text. Approval carries no rejection reasons. A valid request for changes is a review outcome, not a failure to perform the review.

A wire payload can have the right tag and still contain `reasons: [42]`. The decoder rejects that payload, the constructor rejects blank text, and a single valid reason is sufficient. A useful diagnostic identifies the review and failing field rather than dumping the raw payload. The [MoonBit example](references/moonbit.md) implements the two guarantees separately.
