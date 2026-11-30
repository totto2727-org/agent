# Plain TypeScript

A brand separates structurally identical primitives, but it does not inspect a value. Export the type and a validating factory. If the factory uses a predicate, it must check the promised condition (for example, `text.trim().length > 0` for a nonblank string). Do not construct a value with `as Reason`.

For external data, accept `unknown`. Prefer a union's discriminant for decoded values, a property check for structural alternatives, and `typeof` or `instanceof` for primitive or class distinctions. A predicate is useful only for facts those checks cannot already express. For a closed union, a missing case should leave a value that cannot be assigned to `never`.

Only the rejection arm needs `reasons: readonly [Reason, ...Reason[]]`. For authored literals use `satisfies`, not a cast. For projections of existing authoritative types, use utilities such as `Pick`, `Parameters`, or `ReturnType` rather than copying their fields. Neither technique validates wire data.
