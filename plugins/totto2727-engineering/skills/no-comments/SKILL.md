---
name: no-comments
description: Review comments with Comment Sicko and address accepted findings in the scoped diff.
disable-model-invocation: true
---

# No comments

Ask Comment Sicko for a fresh perspective. The reviewer proposes changes; only the parent edits.

## Scope

Use the caller's files or diff. Otherwise use the current diff against the base branch, defaulting to `main`, including working-tree changes.

## Steps

1. Use the [worker selection guide](../poteto-mode/SKILL.md#workers) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-workflow/skills/poteto-mode/SKILL.md#workers)) to start an independent read-only reviewer. Give it the [Comment Sicko brief](references/comment-sicko.md) verbatim, then the scope. Choose a reasoning level suited to the review. If no independent reviewer is available, make a fresh pass with the brief and label it a self-review.
2. Inspect the report. Reject application-code edits, scope escapes, deletions that violate a proven exception, misapplied `MUST KILL` reasons, and flags against intentional code protected by an exception. Keep flags about surprising code you control actionable; do not keep comments as substitutes for fixes. Check for missed lint and TypeScript suppressions within scope. Safety or correctness suppressions remain `MUST KILL`: fix the underlying problem rather than deleting the directive in isolation. For an unsubstantiated `IMPORTANT` or `do not remove` marker, trace the symbol or use [why](../why/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-communication/skills/why/SKILL.md)). Reject a proposed deletion only when a specific exception has evidence. Keep an unresolved claim about an external constraint under `REVIEW` until someone verifies it; do not treat it as a proven exception. If you reject the report, tell the reviewer why and request one fresh review. If that review also fails, set aside the rejected findings, report them as open, and proceed with accepted findings.
3. Fix trivial accepted findings directly: delete a dead path, drop an unused parameter, or use the existing API. If any finding needs a design change, use [architect](../architect/SKILL.md) once for the accepted set and surrounding code. Stop at the sketch before implementing.
4. Make the smallest in-scope change that fixes the root cause. Remove the named workarounds within scope. If the root cause lies outside scope, make the smallest valid in-scope fix and report the rest as open. Use [principle-fix-root-causes](../principle-fix-root-causes/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-principle/skills/principle-fix-root-causes/SKILL.md)) and [principle-redesign-from-first-principles](../principle-redesign-from-first-principles/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-principle/skills/principle-redesign-from-first-principles/SKILL.md)) for guidance, not to widen the scope. Do not add guards that only hide a symptom.
5. For comments such as `do not remove`, `do not change wording`, or `talk to X before changing`, keep verified external constraints and preserve unresolved `REVIEW` items. For other accepted deletions, offer the least costly in-scope way to enforce the constraint with a type, runtime check, test, or CI rule. Wait for approval; unattended runs and evaluations require prior approval. If approved, enforce the constraint before deleting the comment. Otherwise, delete the comment if its deletion was accepted, report the unenforced constraint, and outline any work that falls outside scope.
6. Report the deletion count, protected or restored comments, `REVIEW` items, any rerun and design sketch, fixes, proposed and implemented checks, unenforced constraints, and other open findings.
