---
name: write-adr
description: Write or review an architecture decision record explaining a choice, its alternatives, and its consequences.
---

# Write an architecture decision record

Use [technical-writing](../technical-writing/SKILL.md) as the baseline for writing and review. The rules below specialize it for a historical decision record.

## Rules

Record one decision, what forced the choice, and why the owner preferred it to realistic alternatives. Use the repository's ADR location, numbering, and approval convention. Without a convention, use `docs/adr/YYYY-MM-DD-short-title.md`. A proposal stays proposed until the decision owner accepts it. When an accepted decision changes, link a superseding record rather than rewriting its original rationale.

## Template

```markdown
# <Decision in a sentence>

Status: <Proposed, accepted, or superseded; include the decision date or record when known.>

## Context

<Problem, constraints, and evidence available at the time.>

## Decision

<Chosen option and the constraint that decided it.>

## Alternatives

<Credible alternative and why it lost, or why there was no viable alternative.>

## Consequences

<Benefit, accepted cost, and impact on users or maintainers.>
```

## Review

1. Can someone explain why the decision was made without reading the implementation diff? Check the decisive constraint against the evidence cited.
2. Check that alternatives were viable at the time, and that consequences include costs as well as benefits.
3. Verify the status against the owner's decision. For a replacement, follow the links in both directions and ensure the old rationale remains intact.
