---
name: write-adr
description: Write or review an architecture decision record explaining a choice, its alternatives, and its consequences.
---

# Write an architecture decision record

Use [audit-english-docs](../audit-english-docs/SKILL.md) for the English writing baseline and review. An ADR records one durable project decision, not a work log or an implementation note.

## Rules

- Store the record at `docs/adr/YYYY-MM-DD-kebab-case-title.md`. The storage path in the record must match its actual filename.
- Start with `confirmed: false` and `scope: general` in YAML frontmatter. Only the decision owner's approval of the record sets `confirmed: true`. Completing the implementation is not approval.
- Preserve a confirmed record. For a changed decision, file a new ADR linking back to the original. The only edit to the original is a final `> Superseded by [<new ADR title>](<path>)` line.

## Template

Use the [ADR template](assets/template.md.jinja). In order, include frontmatter, `# ADR: <title>`, filing date, decision owner, origin, storage path, `Context`, `Decision`, and `Consequences`. Put the option table (`Option`, `Summary`, `Result`, `Rationale`) in Decision. Consequences must cover additions, existing impact, future constraints, and costs or limitations. Include `Related records` when applicable. Keep the generated footer before any supersession notice. When rendering Jinja, use `StrictUndefined` and `keep_trailing_newline=True`.

## Review

1. Check the filename, recorded path, metadata and section order. Verify confirmation against the owner's approval, not the status of an implementation PR.
2. Check each option against the constraints and evidence available at the time. Can the reader tell why one was chosen and what cost was accepted?
3. Follow related and supersession links. Compare an already confirmed record with the approved version: the only permitted addition is its terminal supersession notice.
