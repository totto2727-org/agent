# MoonBit

## A checked constructor: `pub` versus `pub(all)`

```moonbit
pub struct Reason {
  text : String
}

pub suberror BlankReason

pub fn Reason::Reason(text : String) -> Reason raise BlankReason {
  if text.trim().is_empty() { raise BlankReason }
  { text, }
}
```

`pub struct Reason` exposes the type without allowing another package to construct its record literal. With the import alias `model`, consumers call `@model.Reason(text)`; this invokes `Reason::Reason` and may raise `BlankReason`. Do not expose `pub(all)` on this record. An external package test exercises this boundary; code in the defining package has more access.

## A directly constructible variant

```moonbit
pub(all) enum Review {
  Approved
  ChangesRequested(Reason, Array[Reason])
}

pub fn first_objection(review : Review) -> Reason? {
  match review {
    Approved => None
    ChangesRequested(first, _) => Some(first)
  }
}
```

Here `pub(all)` is intentional: even a caller directly constructing `ChangesRequested` must supply a validated first `Reason`. Matching exposes that first reason without indexing the array. Adding a third variant makes the match incomplete rather than silently returning `None`.
