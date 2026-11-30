# Rust

Keep the field of `pub struct Reason(String)` private and expose a fallible `Reason::new` or `TryFrom<String>` that rejects blank text. A type alias does not distinguish two string IDs. A public tuple field or public struct fields would let callers skip the check. If using Serde, route deserialization through the checked conversion, not an unchecked field assignment.

Use an enum for `Approved` versus `ChangesRequested { first: Reason, rest: Vec<Reason> }`. Match the alternatives explicitly when extending the enum should force the caller to reconsider. Do not use `unwrap()` to obtain the first reason from a potentially empty `Vec`.
