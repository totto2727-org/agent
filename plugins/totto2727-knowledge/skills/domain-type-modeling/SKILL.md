---
name: domain-type-modeling
description: Choose between optional fields, variants, and constrained collections when a domain operation needs a stronger type.
---

# Domain type modeling

Choose the simplest type on which the promised operation makes sense for **every** value. If a counterexample is legitimate, handle it. If the domain rules it out, change the representation so callers cannot construct it.

## Example: the outcome of a review

A review either passes or requests changes. A request for changes must give at least one reason. A flag and a list admit two contradictory values: a passing review with reasons for rejection, and a rejected review with no reason. Making the list optional does not resolve either contradiction.

```moonbit
pub(all) enum Review {
  Approved
  ChangesRequested(String, Array[String])
}

pub fn first_objection(review : Review) -> String? {
  match review {
    Approved => None
    ChangesRequested(first, _) => Some(first)
  }
}
```

The variant determines whether reasons belong here at all. The mandatory first reason plus the remaining reasons guarantees a count of at least one without indexing a list. It does **not** guarantee nonblank text: validate that separately at input if the domain requires it. While a reviewer is drafting, zero reasons is legitimate; keep an ordinary list until submission.

## The same decision in other type systems

| Environment            | Representation of the submitted review                                                                                                                                                                                          |
| ---------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Plain TypeScript       | A discriminated union. Give only the rejection arm a `reasons: readonly [string, ...string[]]` field. Decode external input before treating it as this type.                                                                    |
| TypeScript with Effect | Use the same domain union. If a runtime schema owns the wire format, decode its tagged alternatives and derive the type from the schema. A request for changes is a successful review outcome, not a failure to run the review. |
| Rust                   | An `enum` with `Approved` and `ChangesRequested { first: String, rest: Vec<String> }`. Matching the latter gives a first reason without `unwrap()`.                                                                             |
| MoonBit                | An enum with a payload only on the variant that needs it, as above.                                                                                                                                                             |

**When not to strengthen the type:** if a request for changes may have no reason, a plain list on the rejection variant is correct. If two values are both required but easy to swap (for example, a reviewer ID and a submission ID), separate domain types solve that problem; more variants do not.
